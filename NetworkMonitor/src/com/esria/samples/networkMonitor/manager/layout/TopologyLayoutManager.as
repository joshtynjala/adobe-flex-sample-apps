/*
* Manages layout for network topology view.
* Devices are laid out according to x,y with connectors if any are specified.
*/

package com.esria.samples.networkMonitor.manager.layout
{
import com.esria.samples.networkMonitor.view.Thumb;
import com.esria.samples.networkMonitor.vo.ApplicationViews;
import com.esria.samples.networkMonitor.vo.Device;
import flash.display.Graphics;
import mx.containers.Canvas;
import mx.core.UIComponent;
import mx.effects.Fade;
import mx.effects.Move;
import mx.effects.Parallel;
import mx.effects.easing.Exponential;
import mx.events.EffectEvent;
	
public class TopologyLayoutManager extends LayoutManagerBase
{
	private var _connectors:UIComponent; // Used to draw the connectors.
	private var _fadeParallel:Parallel;
	
	function TopologyLayoutManager(view:Canvas)
	{
		super(view);
	}
	
	override public function applyLayout(animate:Boolean):void
	{
		var deviceData:Device;
		var uiComponent:UIComponent;
		var i:String;
		var id:String;
		if (animate)
		{
			var children:Array = new Array();
			
			for (i in items)
			{
				deviceData = Device(items[i]);
				id = deviceData.id;
				uiComponent = UIComponent(itemHash[id]);
				if (uiComponent is Thumb)
				{
					deviceData = Device(items[i]);
					id = deviceData.id;
					uiComponent = UIComponent(itemHash[id]);
					// Create a Move instance for animation.
					var move:Move = createMoveEffectInstance(uiComponent, deviceData.x, deviceData.y);
					if (move != null)
						children.push(move);
					
					Thumb(uiComponent).view = ApplicationViews.NETWORK_TOPOLOGY;
					Thumb(uiComponent).backgroundColor = undefined;
				}
				else // Since topology might not have been the default view (in which case x,y would have been set) set x,y here.
				{
					uiComponent.x = deviceData.x;
					uiComponent.y = deviceData.y;
				}
				
				// Only animate if there are items to animate. When new data is pushed to this view the layout does not change.
				if (children.length > 0)
				{
					_parallel = new Parallel();
					_parallel.children = children;
					_parallel.duration = 1000;
					_parallel.play();
					_parallel.addEventListener(EffectEvent.EFFECT_END, onEffectEnd);
				}
			}
		}
		else
		{
			// Position the items without animating.
			for (i in items)
			{
				deviceData = Device(items[i]);
				id = deviceData.id;
				uiComponent = UIComponent(itemHash[id]);
				uiComponent.x = deviceData.x;
				uiComponent.y = deviceData.y;
				
				if (uiComponent is Thumb)
					Thumb(uiComponent).view = ApplicationViews.NETWORK_TOPOLOGY; // Set the thumb to the correct view.
				else
					uiComponent.alpha = 1;
			}
			
			// Create the connectors.
			// This must be done after the device thumbs are added and positioned since we look up the target components.
			if (_connectors == null)
				drawConnectors();
		}
	}
	
	private function drawConnectors():void
	{
		_connectors = new UIComponent();
		var graphics:Graphics = _connectors.graphics;
		graphics.lineStyle(1, 0x666666);
		for (var i:String in items)
		{
			var deviceData:Device = Device(items[i]);
			if (deviceData.connections != null)
			{
				var connections:Array = deviceData.connections;
				var source:UIComponent = itemHash[deviceData.id];
				for (var j:String in connections) // Loop through the connections array and create connector lines.
				{
					var targetId:String = connections[j];
					var target:UIComponent = itemHash[targetId];
					// Connect each device according to the center point.
					var sourceX:Number = Math.round(source.x + source.width / 2);
					var sourceY:Number = Math.round(source.y + source.height / 2);
					var targetX:Number = Math.round(target.x + target.width / 2);
					var targetY:Number = Math.round(target.y + target.height / 2);
					graphics.moveTo(sourceX, sourceY);
					graphics.lineTo(targetX, targetY);
				}
			}
		}
		
		_view.addChildAt(_connectors, 0);
	}
	
	override public function fadeInGraphics(b:Boolean):void
	{
		if (_connectors == null)
			drawConnectors();
		
		// Cancel the effect if it is playing so we get smooth transitions.
		if (_fadeParallel != null && _fadeParallel.isPlaying)
			_fadeParallel.end();
			
		_fadeParallel = new Parallel();
		var fade:Fade;
		for (var i:String in items)
		{
			var id:String = Device(items[i]).id;
			if (!(itemHash[id] is Thumb)) // If the item is not a Thumb apply a fade to it.
			{
				fade = new Fade(itemHash[id]);
				fade.alphaTo = b ? 1 : 0;
				fade.easingFunction = Exponential.easeOut;
				_fadeParallel.addChild(fade);
			}
		}
		
		fade = new Fade(_connectors);
		fade.alphaTo = b ? 1 : 0;
		fade.easingFunction = Exponential.easeOut;
		_fadeParallel.addChild(fade);
		_fadeParallel.play();
	}
}
}