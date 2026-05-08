/*
* Used to pass data when sorting the devices in Grid view.
*/

package com.esria.samples.networkMonitor.event
{
import com.adobe.cairngorm.control.CairngormEvent;

public class SortDevicesEvent extends CairngormEvent
{
	// Event type.
	public static const SORT_DEVICES:String = "sortDevices";
	
	// The data field to sort on.
	public var sortBy:String;
	// The sort order.
	public var sortOrder:String;

	public function SortDevicesEvent(sortBy:String, sortOrder:String)
	{
		super(SORT_DEVICES);
		this.sortBy = sortBy;
		this.sortOrder = sortOrder;
	}
}
}