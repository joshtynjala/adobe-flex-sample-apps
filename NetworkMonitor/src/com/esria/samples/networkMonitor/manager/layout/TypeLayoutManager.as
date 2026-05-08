/*
* Manages layout for type view.
* Devices are laid out in columns. The header class is TypeHeader.
*/

package com.esria.samples.networkMonitor.manager.layout
{
import com.esria.samples.networkMonitor.view.Thumb;
import com.esria.samples.networkMonitor.vo.ApplicationViews;
import com.esria.samples.networkMonitor.vo.Device;
import com.esria.samples.networkMonitor.vo.TypeLayout;
import flash.geom.Point;
import mx.containers.Canvas;
import mx.core.UIComponent;
import mx.effects.Fade;
import mx.effects.Move;
import mx.effects.Parallel;
import mx.effects.easing.Exponential;
import mx.events.EffectEvent;
import mx.collections.ArrayCollection;

public class TypeLayoutManager extends LayoutManagerBase
{
	// Array of TypeLayout objects.
	private var _types:ArrayCollection;
	
	// Used to store parallel effects when fading by device type. Keyed by type string, value is Parallel.
	private var _parallelEffectHash:Object = new Object();
		
	// Stores the minimized state of a type. Keyed off of the type string, value is Boolean.
	private var _minimizedHash:Object = new Object();
	
	// Layout spacing.
	private static const _BEGIN_Y:Number = 7;
	private static const _PADDING_RIGHT:Number = 0;
	private static const _PADDING_LEFT:Number = 50;
	private static const _HORIZONTAL_COLUMN_GAP:Number = 25;
	private static const _HORIZONTAL_GAP:Number = 50;
	private static const _VERTICAL_GAP:Number = 20;
	
	function TypeLayoutManager(view:Canvas)
	{
		super(view);
	}
	
	public function set types(a:ArrayCollection):void
	{
		// Default all of the types to visible=true;
		var len:Number = a.length;
		for (var i:Number = 0; i < len; i++)
		{
			var typeLayout:TypeLayout = TypeLayout(a.getItemAt(i));
			_minimizedHash[typeLayout.id] = true;
		}
		
		_types = a;
	}
	
	override public function applyLayout(animate:Boolean):void
	{
		var deviceData:Device;
		var thumb:Thumb;
		var uiComponent:UIComponent;
		var s:String;
		var id:String;
		var columnCount:Number = 0;			// The number of columns of visible types.
		var totalTypeWidth:Number = 0;		// The total width of the visible types.
		var len:Number = _types.length;
		var typeLayout:TypeLayout;
		var typeHash:Object = new Object();	// Keyed off of type string made up of TypeLayout objects.
		
		// Loop through _types to calculate the number of columns and the column widths.
		for (var i:Number = 0; i < len; i++) 
		{
			typeLayout = TypeLayout(_types.getItemAt(i));
			if (_minimizedHash[typeLayout.id])
			{
				columnCount += 1;							// If the type is visible increment the columnCount.
				totalTypeWidth += typeLayout.defaultWidth;	// If the type is visible add the defaultWidth to the total.
			}
			
			typeLayout.reset();
			typeLayout.x = _PADDING_LEFT;	// Set the default x coord.
			typeHash[typeLayout.id] = typeLayout;
		}
		
		var availableWidth:Number = _view.width - _PADDING_LEFT - _PADDING_RIGHT - (columnCount - 1) * _HORIZONTAL_COLUMN_GAP;
		
		// Loop through _types again and calculate width, itemsPerRow, deltaX and x.
		for (i = 0; i < len; i++)
		{
			typeLayout = TypeLayout(_types.getItemAt(i));
			if (_minimizedHash[typeLayout.id])
			{
				var typeWidth:Number = Math.round((typeLayout.defaultWidth / totalTypeWidth) * availableWidth);
				typeLayout.width = typeWidth;
				var itemsPerRow:Number = calculateDevicesPerRow(typeWidth);
				typeLayout.itemsPerRow = itemsPerRow;
				typeLayout.deltaX = calculateDeltaX(typeWidth, itemsPerRow);
				for (var j:Number = i + 1; j < len; j++) // Increment the beginX of the proceeding types.
				{
					typeLayout = TypeLayout(_types.getItemAt(j));
					typeLayout.x += _HORIZONTAL_COLUMN_GAP + typeWidth;
				}
			}
		}
				
		var point:Point;
		
		// If this is the default view then we don't want to animate.
		if (animate)
		{
			var children:Array = new Array();
			
			for (s in items)
			{
				deviceData = Device(items[s]);
				id = deviceData.id;
				uiComponent = UIComponent(itemHash[id]);
				
				// Only position an item if it is a Thumb. Icon instances are not displayed in this view.
				if (uiComponent is Thumb)
				{
					point = null;
					Thumb(uiComponent).view = ApplicationViews.TYPE;
					
					if (_minimizedHash[deviceData.type])
					{
						typeLayout = TypeLayout(typeHash[deviceData.type]);
						point = calculateXY(typeLayout.total++, typeLayout.itemsPerRow, typeLayout.x, _BEGIN_Y, typeLayout.deltaX, _VERTICAL_GAP);
						if (point != null)
						{
							uiComponent.includeInLayout = true;
							// Create a Move instance for animation.
							var move:Move = createMoveEffectInstance(uiComponent, point.x, point.y);
							if (move != null)
								children.push(move);
						}
					}

					Thumb(uiComponent).backgroundColor = undefined;
				}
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
		else
		{
			for (s in items)
			{
				deviceData = Device(items[s]);
				id = deviceData.id;
				uiComponent = UIComponent(itemHash[id]); // Look up the item in the hash.
				
				// Only position an item if it is a Thumb. Icon instances are not displayed in this view.
				if (uiComponent is Thumb)
				{
					point = null;
					Thumb(uiComponent).view = ApplicationViews.TYPE;
					
					if (_minimizedHash[deviceData.type])
					{
						typeLayout = TypeLayout(typeHash[deviceData.type]);
						point = calculateXY(typeLayout.total++, typeLayout.itemsPerRow, typeLayout.x, _BEGIN_Y, typeLayout.deltaX, _VERTICAL_GAP);
						
						if (point != null)
						{
							uiComponent.x = point.x;
							uiComponent.y = point.y;
						}
					}
				}
			}
		}
	}
	
	private function calculateDevicesPerRow(columnWidth:Number):Number
	{
		var i:Number = 1;
		while(true)
		{
			var totalWidth:Number = i * _HORIZONTAL_GAP + Thumb.WIDTH * (i + 1);
			if (totalWidth > columnWidth)
				return i;
			
			i += 1;
		}
		
		return i;
	}
	
	// Calculates the X spacing between thumbs so the layout is evenly spaced horizontally in a column.
	private function calculateDeltaX(columnWidth:Number, perRow:Number):Number
	{
		return Math.round((columnWidth - perRow * Thumb.WIDTH) / (perRow + 1));
	}
	
	// Calculates the x,y for a device in a column.
	private function calculateXY(count:Number, perRow:Number, beginX:Number, beginY:Number, deltaX:Number, verticalGap:Number):Point
	{
		// Figure out which column in the row we are at.
		var colIndex:Number;
		if (count < perRow)
			colIndex = count;
		else
			colIndex = count % perRow;

		var point:Point = new Point();
		if (Math.round(count / perRow) ==  count / perRow)// New row
			point.x = beginX + deltaX;
		else
			point.x = beginX + deltaX * (colIndex + 1) + colIndex * Thumb.WIDTH;
		
		point.y = Math.floor(count / perRow) * Thumb.HEIGHT + beginY;
		
		// Add a vertical gap if we are past the first row.
		if (count >= perRow)
			point.y += Math.floor(count / perRow) * verticalGap;
		
		return point;
	}
	
	// Displays the devices according to type.
	public function showByType(deviceType:String, bShow:Boolean):void
	{
		if (_parallelEffectHash[deviceType] != null && Parallel(_parallelEffectHash[deviceType]).isPlaying)
			Parallel(_parallelEffectHash[deviceType]).pause();
		
		var parallel:Parallel = new Parallel();	
		
		var alphaTo:Number = bShow? 1 : 0;
		var deviceType:String = deviceType;
		for (var s:String in itemHash)
		{
			var thumb:Thumb = itemHash[s] as Thumb;
			if (thumb != null && thumb.type == deviceType)
			{
				var fade:Fade = new Fade(thumb);
				fade.alphaTo = alphaTo;
				if (!bShow)
					fade.addEventListener(EffectEvent.EFFECT_END, onEffectEndFadeOut);
				else
					thumb.visible = true; // Make the thumb is visible since it is hidden in onEffectEndFadeOut.
					
				parallel.addChild(fade);
			}
		}
		
		parallel.play();
		_parallelEffectHash[deviceType] = parallel;
			
		_minimizedHash[deviceType] = bShow;
		
		applyLayout(true);
	}
	
	public function onEffectEndFadeOut(e:EffectEvent):void
	{
		// Remove the thumb from the layout after the effect occurs.
		// If it is done above when the fade effect is applied and the thumb
		// is below the fold of a Canvas that has a scroll bar, then the thumb
		// will show up outside of the scrollable mask.
		var fade:Fade = Fade(e.currentTarget);
		var thumb:Thumb = Thumb(fade.target);
		thumb.includeInLayout = false;
		thumb.visible = false; // Hide the thumb so it does not get click events.
	}
	
	public function reset():void
	{
		// If a user switches views, this view reverts to showing all devices to reset the hash.
		for (var s:String in _minimizedHash)
			_minimizedHash[s] = true;
		
		for (s in itemHash)
		{
			if (itemHash[s] is Thumb) // Show the thumb in case it was hidden if the type was minimized.
			{
				Thumb(itemHash[s]).visible = true;
				Thumb(itemHash[s]).alpha = 1;
			}
		}
	}
}
}