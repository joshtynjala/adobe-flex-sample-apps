/*
* Used to display an item in TypeHeader.
*/

package com.esria.samples.networkMonitor.view.type
{
import flash.display.GradientType;
import flash.display.SpreadMethod;
import flash.display.Sprite;
import flash.events.MouseEvent;
import flash.geom.Matrix;
import mx.controls.Button;
import mx.controls.Label;
import mx.core.BitmapAsset;
import mx.core.UIComponent;
import mx.events.EffectEvent;

public class TypeHeaderItem extends UIComponent
{
	public var type:String;
	
	private var _label:Label;				// Displays _text.
	private var _header:Sprite;				// The background graphic for the header.
	private var _text:String;				// The value for _label.
	private var _textChanged:Boolean;		// Flag for commitProperties.
	private var _gradient:Sprite; 			// Gradient graphic below the header. This extends and is visible below the device thumbs in the type view.
	private var _maximized:Boolean = true;
	private var _minimizeButton:Button;		// Button to minimize the header.
	
	public static const HEADER_HEIGHT:Number = 30; // The height of the header portion not including the gradient.
	
	[Embed(source="/assets/minimize_up.png")]
	private static const _MINIMIZE_UP:Class;
	[Embed(source="/assets/minimize_over.png")]
	private static const _MINIMIZE_OVER:Class;
		
	function TypeHeaderItem()
	{
		super();
	}
	
	[Inspectable]
	public function set text(t:String):void
	{
		_text = t;
		_textChanged = true;
		invalidateProperties();
	}
	
	override protected function createChildren():void
	{
		super.createChildren();
		
		if (!_header)
		{
			_header = new Sprite();
			_header.addEventListener(MouseEvent.MOUSE_OVER, onMouseOverHeader);
			_header.addEventListener(MouseEvent.MOUSE_OUT, onMouseOutHeader);
			_header.addEventListener(MouseEvent.CLICK, onClickHeader);
			_header.mouseEnabled = false;
			addChild(_header);
		}
		
		if (!_label)
		{
			_label = new Label();
			_label.setStyle("textAlign", "center");
			_label.mouseEnabled = _label.mouseChildren = false; // Need mouseChildren=false since Label has mouse-able children.
			addChild(_label);
		}
		
		if (!_gradient)
		{
			_gradient = new Sprite();
			_gradient.mouseEnabled = false;
			addChild(_gradient);
		}
		
		if (!_minimizeButton)
		{
			_minimizeButton = new Button();
			_minimizeButton.width = 14;
			_minimizeButton.height = 15;
			_minimizeButton.setStyle("upSkin", _MINIMIZE_UP);
			_minimizeButton.setStyle("overSkin", _MINIMIZE_OVER);
			_minimizeButton.setStyle("downSkin", _MINIMIZE_UP);
			_minimizeButton.addEventListener(MouseEvent.CLICK, onClickMinimizeButton);
			addChild(_minimizeButton);
			
			// When the header is maximized hitArea=_minimizeButton.
			hitArea = _minimizeButton;
		}
	}
	
	// Header is only mouseEnabled in the minimized state.
	private function onMouseOverHeader(e:MouseEvent):void
	{
		_label.setStyle("color", getStyle("textRollOverColor"));
	}
	
	private function onMouseOutHeader(e:MouseEvent):void
	{
		_label.setStyle("color", undefined);
	}
	
	private function onClickHeader(e:MouseEvent):void
	{
		maximize(!_maximized);
	}
	
	private function onClickMinimizeButton(e:MouseEvent):void
	{
		if (enabled)
			maximize(!_maximized);
	}
	
	override protected function updateDisplayList(unscaledWidth:Number, unscaledHeight:Number):void
	{
		super.updateDisplayList(unscaledWidth, unscaledHeight);
		
		_label.width = unscaledWidth;
		_label.height = 30;
		_label.y = getStyle("paddingTop");
		
		var gradientColors:Array = getStyle("backgroundGradientColors");
		_header.graphics.clear();
		_header.graphics.beginFill(gradientColors[0]);
		_header.graphics.drawRoundRectComplex(0, 0, unscaledWidth, HEADER_HEIGHT, 8, 8, 0, 0);
		
		_gradient.y = HEADER_HEIGHT;
		_gradient.graphics.clear();
		var colors:Array = [gradientColors[0], gradientColors[1]];
		var alphas:Array = [100, 100];
		var ratios:Array = [0, 255];
		var matrix:Matrix = new Matrix();
		// Flip the width/height values since the matrix will be rotated.
		matrix.createGradientBox(unscaledHeight - HEADER_HEIGHT, unscaledWidth, 0, 0, 0);
		matrix.rotate(Math.PI/2);
		_gradient.graphics.beginGradientFill(GradientType.LINEAR, colors, alphas, ratios, matrix, SpreadMethod.PAD);  
		_gradient.graphics.drawRect(0, 0, unscaledWidth, unscaledHeight - HEADER_HEIGHT);
		
		_minimizeButton.x = unscaledWidth - 20;
		_minimizeButton.y = getStyle("paddingTop");
	}
	
	override protected function commitProperties():void
	{
		super.commitProperties();
		
		if (_textChanged)
		{
			_label.text = _text;
			_textChanged = false;
		}
	}
	
	public function showLabel(b:Boolean):void
	{
		_label.visible = b;
	}
	
	public function get maximized():Boolean
	{
		return _maximized;
	}
	
	public function maximize(b:Boolean):void
	{
		_header.mouseEnabled = !b; // Make the header clickable only if this is maximized.
		
		_minimizeButton.visible = _maximized = b;
	}
}
}