/*
* Displays the horizontal status bars and text for memory and cpu usage.
*/

package com.esria.samples.networkMonitor.view
{
import com.esria.samples.networkMonitor.vo.PercentRanges;
import flash.display.Sprite;
import mx.controls.Label;
import mx.core.UIComponent;
import mx.effects.AnimateProperty;
import mx.effects.Resize;
import mx.effects.easing.Exponential;

public class StatusBar extends UIComponent
{
	private var _animateProperty:AnimateProperty;	// Animates the bar width.
	private var _label:Label;						// Displays _text.
	private var _backgroundBar:Sprite;				// The grey background of the colored bar.
	private var _bar:Sprite;						// The colored bar.
	private var _text:String;						// The value for _label.
	private var _textChanged:Boolean;				// Flag for commitProperties.
	private var _value:Number = 0;					// The value for the bar.
	private var _valueChanged:Boolean;				// Flag for commitProperties.
	private var _currentColor:Number;				// The current color of the bar.
	
	private static const _BAR_HEIGHT:Number = 8;
	private static const _LABEL_WIDTH:Number = 30;
	
	function StatusBar()
	{
		super();
		width = 100; // Set a default width.
		
		_animateProperty = new AnimateProperty(this);
		_animateProperty.property = "barWidth";
		_animateProperty.roundValue = true;
		_animateProperty.easingFunction = Exponential.easeOut;
		_animateProperty.duration = 1000;
	}
	
	public function set barWidth(w:Number):void
	{
		_bar.width = w;
	}
	
	public function get barWidth():Number
	{
		return _bar.width;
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
		
		if (!_label)
		{
			_label = new Label();
			_label.setStyle("textAlign", "right");
			addChild(_label);
		}
		
		if (!_backgroundBar)
		{
			_backgroundBar = new Sprite();
			_backgroundBar.graphics.beginFill(0xA2A1A3);
			_backgroundBar.graphics.drawRect(0, 0, 1, _BAR_HEIGHT);
			addChild(_backgroundBar);
		}
		
		if (!_bar)
		{
			_bar = new Sprite();
			_bar.graphics.drawRect(0, 0, 1, _BAR_HEIGHT);
			addChild(_bar);
		}
	}
	
	override protected function updateDisplayList(unscaledWidth:Number, unscaledHeight:Number):void
	{
		super.updateDisplayList(unscaledWidth, unscaledHeight);
		
		_label.width = _LABEL_WIDTH;
		_label.height = 20;
		_label.y = -4;
		
		_backgroundBar.x = _LABEL_WIDTH;
		_backgroundBar.width = maxBarWidth;
		_backgroundBar.height = _BAR_HEIGHT;
		
		_bar.x = 30;
		_bar.width = Math.round(_value * .01 * maxBarWidth);
		_bar.height = _BAR_HEIGHT;
	}
	
	override protected function commitProperties():void
	{
		super.commitProperties();
		
		if (_textChanged)
		{
			_label.text = _text;
			_textChanged = false;
		}
		
		if (_valueChanged)
		{
			// Stop the current transition if it is playing.
			if (_animateProperty != null && _animateProperty.isPlaying)
				_animateProperty.end();
			
			var color:Number;
			if (_value > PercentRanges.MAXIMUM_MEDIUM)
				color = PercentRanges.COLOR_HIGH;
			else if (_value > PercentRanges.MAXIMUM_LOW)
				color = PercentRanges.COLOR_MEDIUM;
			else
				color = PercentRanges.COLOR_LOW;
			
			// Only redraw if the color has changed.
			// The bar is initially set to width=1 and modified using _animateProperty.
			if (_currentColor != color)
			{
				_bar.graphics.clear();
				_bar.graphics.beginFill(color);
				_bar.graphics.drawRect(0, 0, 1, _BAR_HEIGHT);
			}
			
			_currentColor = color;
			
			_animateProperty.fromValue = barWidth;
			_animateProperty.toValue = Math.round(_value * .01 * maxBarWidth);
			_animateProperty.play();
			
			_valueChanged = false;
		}
	}
	
	// Returns the max available width for the bar.
	private function get maxBarWidth():Number
	{
		return width - _LABEL_WIDTH;
	}
	
	public function set value(n:Number):void
	{
		if (_value != n)
		{
			_value = n;
			_valueChanged = true;
			invalidateProperties();
		}
	}
	
	// Since we are using device fonts only show the font if the alpha is 1 so we get proper fading.
	override public function set alpha(value:Number):void
	{
		super.alpha = value;
		_label.visible = value == 1;
	}
}
}