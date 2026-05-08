/*
* Stores data for laying out a particular device type in type view.
*/

package com.esria.samples.networkMonitor.vo
{
public class TypeLayout
{
	[Bindable]
	public var x:Number;
	[Bindable]
	public var width:Number;

	public var id:String;				// This must match one of the static type strings in Device.
	public var text:String;
	
	// The following are used for calculating the layout in DeviceTypeLayoutManager.
	public var itemsPerRow:Number;
	public var deltaX:Number;
	public var total:Number;			// The total number of devices in this type.
	public var defaultWidth:Number;
	
	function TypeLayout(id:String, text:String, x:Number, width:Number)
	{
		this.id = id;
		this.text = text;
		this.x = x;
		this.width = width;
		defaultWidth = width;
	}
	
	public function reset():void
	{
		x = 0;
		itemsPerRow = 0;
		deltaX = 0;
		total = 0;
	}
}
}