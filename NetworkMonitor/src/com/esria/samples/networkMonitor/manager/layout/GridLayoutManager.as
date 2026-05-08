/*
* Manages layouts for Grid view.
* Lays out items in rows. The header class is GridHeader.
* The Grid view is not a traditional DataGrid 
* because the container which holds the device rows is
* shared with the network topology and type views.
*/

package com.esria.samples.networkMonitor.manager.layout
{
import com.esria.samples.networkMonitor.view.Thumb;
import com.esria.samples.networkMonitor.view.grid.GridHeader;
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
import mx.styles.StyleManager;
	
public class GridLayoutManager extends LayoutManagerBase
{
	private var _row0BackgroundColor:Number;	// Used for the alternate row colors.
	private var _row1BackgroundColor:Number;	// Used for the alternate row colors.
	private var _gridColumnLines:UIComponent;	// Used to draw the grid columns.
	private var _fade:Fade;
	
	private static const _ROW_HEIGHT:Number = 33;
	private static const _BEGIN_X:Number = 50;
	private static const _BEGIN_Y:Number = 10;
	
	function GridLayoutManager(view:Canvas)
	{
		super(view);
		
		// Get the alternating row colors from the styleSheet.
		if (StyleManager.getStyleDeclaration("GridLayoutManager") != null &&
			StyleManager.getStyleDeclaration("GridLayoutManager").getStyle("alternatingItemColors") != null)
		{
			var colors:Array = StyleManager.getStyleDeclaration("GridLayoutManager").getStyle("alternatingItemColors");
			_row0BackgroundColor = colors[0];
			_row1BackgroundColor = colors[1];
		}
	}
	
	override public function applyLayout(animate:Boolean):void
	{
		var deviceData:Device;
		var uiComponent:UIComponent;
		var i:Number;
		var len:Number = items.length;
		var thumbCount:Number = 0;
		var thumb:Thumb;
		var id:String;
		
		if (_parallel != null && _parallel.isPlaying)
			_parallel.pause();
		
		// If this is the default view then animate will be false.
		if (animate)
		{
			var children:Array = new Array();
			for (i = 0; i < len; i ++)
			{
				deviceData = Device(items[i]);
				id = deviceData.id;
				uiComponent = UIComponent(itemHash[id]);
				
				// Only position an item if it is a Thumb. Icon instances are not displayed in this view.
				if (uiComponent is Thumb)
				{
					thumb = Thumb(uiComponent);
					// Make sure the items at the bottom are always on top for the transition.
					// This will make it so items moving down are always below the items moving up.
					_view.setChildIndex(thumb, len - thumbCount);
					thumb.view = ApplicationViews.GRID;
					thumb.backgroundColor = Math.floor(thumbCount / 2) == thumbCount / 2 ? _row0BackgroundColor : _row1BackgroundColor;
					
					var targetY:Number = thumbCount * _ROW_HEIGHT + _BEGIN_Y;
					var targetX:Number = _BEGIN_X;
					// Create a Move instance for animation.
					var move:Move = createMoveEffectInstance(uiComponent, targetX, targetY);
					if (move != null)
						children.push(move);
					
					thumbCount += 1;
				}
			}
			
			// Only animate if there are items to animate. There could be cases where data is pushed to the client but the
			// order has not changed so there is nothing to animate.
			if (children.length > 0)
			{
				_parallel = new Parallel();
				_parallel.children = children;
				_parallel.duration = 1500;
				_parallel.play();
				_parallel.addEventListener(EffectEvent.EFFECT_END, onEffectEnd);
			}
		}
		else
		{
			for (i = 0; i < len; i ++)
			{
				deviceData = Device(items[i]);
				id = deviceData.id;
				uiComponent = UIComponent(itemHash[id]);
				// Only position an item if it is a Thumb. Icon instances are not displayed in this view.
				if (uiComponent is Thumb)
				{
					thumb = Thumb(uiComponent);
					thumb.view = ApplicationViews.GRID;
					thumb.backgroundColor = Math.floor(thumbCount / 2) == thumbCount / 2 ? _row0BackgroundColor : _row1BackgroundColor;
					uiComponent.x = _BEGIN_X;
					uiComponent.y = thumbCount * _ROW_HEIGHT + _BEGIN_Y;
					
					thumbCount += 1;
				}
			}
		}
		
		if (_gridColumnLines == null)
			drawGridColumnLines();
		
		// Since _gridColumnLines defaults to alpha=0 set it to alpha=1 if animate=false, which means this is the default view.
		if (!animate)
			_gridColumnLines.alpha = 1;
		
		// Make sure _gridColumnLines is always on top.
		_view.setChildIndex(_gridColumnLines, _view.numChildren - 1);
	}
	
	// Draws the vertical grid lines which separates the columns.
	private function drawGridColumnLines():void
	{
		_gridColumnLines = new UIComponent();
		_gridColumnLines.alpha = 0;
		var graphics:Graphics = _gridColumnLines.graphics;
		graphics.lineStyle(1, 0xCCCCCC);
		var len:Number = GridHeader.COLUMN_WIDTHS.length - 1;
		var targetX:Number = 0;
		var lineHeight:Number = items.length * _ROW_HEIGHT;
		for (var i:Number = 0; i < len; i++)
		{
			targetX += Number(GridHeader.COLUMN_WIDTHS.getItemAt(i)) + (i == 0 ? 0 : GridHeader.HASH_WIDTH);
			graphics.moveTo(targetX, 0);
			graphics.lineTo(targetX, lineHeight);
		}
		
		_view.addChild(_gridColumnLines);
	}
	
	override public function fadeInGraphics(b:Boolean):void
	{
		// Cancel the effect if it is playing so we get smooth transitions.
		if (_fade != null && _fade.isPlaying)
			_fade.end();
		
		_fade = new Fade(_gridColumnLines);
		_fade.alphaTo = b ? 1 : 0;
		_fade.easingFunction = Exponential.easeOut;
		_fade.play();
	}
}
}