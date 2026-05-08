/*
* Base class for layout managers.
*/

package com.esria.samples.networkMonitor.manager.layout
{
import flash.events.EventDispatcher;
import mx.containers.Canvas;
import mx.core.UIComponent;
import mx.effects.Move;
import mx.effects.Parallel;
import mx.effects.easing.Exponential;
import mx.events.EffectEvent;

[Event(name="effectEnd", type="mx.events.EffectEvent")]
	
public class LayoutManagerBase extends EventDispatcher
{
	public var items:Array;		// Array of Thumb and Icon objects.
	public var itemHash:Object; // Hash of Thumb and Icon objects keyed by id.
	
	protected var _view:Canvas;
	protected var _parallel:Parallel;
	
	function LayoutManagerBase(view:Canvas)
	{
		_view = view;
	}
	
	// Abstract. Applies and creates the layout for a layout manager.
	public function applyLayout(animate:Boolean):void{}
	
	// Method used to fade in the graphics for a particular view such as the background of the grid view.
	// This method should not fade any of the elements in the items Array.
	public function fadeInGraphics(b:Boolean):void{}
	
	protected function onEffectEnd(e:EffectEvent):void
	{
		dispatchEvent(e);
	}
	
	// Returns whether or not the main transition is occurring.
	public function get transitioning():Boolean
	{
		return _parallel == null ? false : _parallel.isPlaying;
	}
	
	public function stopTransition():void
	{
		if (_parallel != null)
			_parallel.pause(); // Don't call end() otherwise effectEnd will fire.
	}
	
	protected function createMoveEffectInstance(uiComponent:UIComponent, targetX:Number, targetY:Number):Move
	{
		var move:Move;
		if (uiComponent.x != targetX || uiComponent.y != targetY) // Only create a Move effect if the x, y has changed.
		{
			move = new Move(uiComponent);
			move.easingFunction = Exponential.easeOut;
			move.xTo = targetX;
			move.yTo = targetY;
		}
		
		return move;
	}
}
}