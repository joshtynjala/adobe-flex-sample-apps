/*
* Used to display an item in GridHeader.
*/

package com.esria.samples.networkMonitor.view.grid
{
import com.esria.samples.networkMonitor.model.Application;
import com.esria.samples.networkMonitor.vo.SortTypes;
import flash.events.MouseEvent;
import mx.controls.Image;
import mx.controls.Label;
import mx.core.UIComponent;
import mx.styles.StyleManager;

public class GridHeaderItem extends UIComponent
{
	[Inspectable]
	public var sortBy:String;
	
	private var _label:Label;				// Displays _text.
	private var _icon:Image;				// Displays the arrow icon.
	private var _text:String;				// The value for _label.
	private var _textChanged:Boolean;		// Flag for commitProperties.
	private var _sortOrder:String;
	private var _sortOrderChanged:Boolean;	// Flag for commitProperties.
	private var _rollOverColor:Number = -1;
	
	[Embed(source="/assets/arrow_down_icon.png")]
	private static const _ARROW_DOWN:Class;
	[Embed(source="/assets/arrow_up_icon.png")]
	private static const _ARROW_UP:Class;
	
	function GridHeaderItem()
	{
		super();
		
		addEventListener(MouseEvent.MOUSE_OVER, onMouseOver);
		addEventListener(MouseEvent.MOUSE_OUT, onMouseOut);
		
		// Look for a rollover style in StyleManager.
		if (StyleManager.getStyleDeclaration("GridHeaderCell") != null &&
			StyleManager.getStyleDeclaration("GridHeaderCell").getStyle("textRollOverColor") != null)
			_rollOverColor = StyleManager.getStyleDeclaration("GridHeaderCell").getStyle("textRollOverColor");
	}
	
	private function onMouseOver(e:MouseEvent):void
	{
		if (_rollOverColor != -1) // Make sure there is a rollOver color.
			_label.setStyle("color", _rollOverColor);
	}
	
	private function onMouseOut(e:MouseEvent):void
	{
		if (_rollOverColor != -1)
			_label.setStyle("color", inheritingStyles.color);
	}
	
	[Inspectable]
	public function set sortOrder(s:String):void
	{
		_sortOrder = s;
		_sortOrderChanged = true;
		invalidateProperties();
	}
	
	override protected function createChildren():void
	{
		super.createChildren();
		
		if (!_label)
		{
			_label = new Label();
			_label.setStyle("textAlign", "center");
			addChild(_label);
		}
		
		if (!_icon)
		{
			_icon = new Image();
			addChild(_icon);
		}
	}
	
	override protected function updateDisplayList(unscaledWidth:Number, unscaledHeight:Number):void
	{
		super.updateDisplayList(unscaledWidth, unscaledHeight);
		_icon.x = unscaledWidth - 20;
		_icon.y = 6;
		
		_label.width = unscaledWidth;
		_label.height = unscaledWidth;
		
		_icon.width = 13;
		_icon.height = 6;
	}
	
	[Inspectable]
	public function set text(t:String):void
	{
		_text = t;
		_textChanged = true;
		invalidateProperties();
		invalidateDisplayList();
	}
	
	override protected function commitProperties():void
	{
		super.commitProperties();
		if (_textChanged)
		{
			_label.text = _text;
			_textChanged = false;
		}
		
		if (_sortOrderChanged)
		{
			// Figure out which icon to display based on the sort order.
			if (_sortOrder == SortTypes.ORDER_ASC)
				_icon.source = _ARROW_UP;
			else if (_sortOrder == SortTypes.ORDER_DESC)
				_icon.source = _ARROW_DOWN;
			else
				_icon.source = null;
			
			_sortOrderChanged = false;
		}
	}
	
	override protected function measure():void
	{
		super.measure();
		
		measuredMinWidth = measuredWidth = width;
		measuredMinHeight = measuredHeight = height;
	}
}
}