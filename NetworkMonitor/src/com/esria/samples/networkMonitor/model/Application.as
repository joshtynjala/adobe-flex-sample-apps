/*
* Model class for the NetworkMonitor application.
* For brevity, this is the only model class used.
*/

package com.esria.samples.networkMonitor.model
{
import com.esria.samples.networkMonitor.vo.ApplicationViews;
import com.esria.samples.networkMonitor.vo.Device;
import com.esria.samples.networkMonitor.vo.SortTypes;
import com.esria.samples.networkMonitor.vo.TypeLayout;
import flash.events.EventDispatcher;
import mx.collections.ArrayCollection;
	
public class Application extends EventDispatcher
{
	[Bindable]
	public var selectedViewIndex:Number = ApplicationViews.NETWORK_TOPOLOGY; // Set the default view.
	[Bindable]
	public var feedRunning:Boolean = true;
	[Bindable]
	public var selectedDevice:Device;						// Keeps track of the last device that a user clicked for the detail view.
	
	// Used for the type view. Array of TypeLayout objects.
	[Bindable]
	public var types:ArrayCollection = new ArrayCollection([new TypeLayout(Device.TYPE_SWITCH, "Switches", 0, 205),
															new TypeLayout(Device.TYPE_ROUTER, "Routers", 0, 205),
															new TypeLayout(Device.TYPE_SERVER, "Servers", 0, 415)]);
	
	// Sort properties for Grid view.
	[Bindable]
	public var selectedSortBy:String = SortTypes.BY_CPU;		// Set the default sort.
	[Bindable]
	public var selectedSortOrder:String = SortTypes.ORDER_ASC;	// Set the default sort order.
	
	private var _devices:Array;
	
	[Bindable("devicesChanged")]
	public function set devices(a:Array):void // Array of Device objects.
	{
		_devices = a;
		sort(selectedSortBy, selectedSortOrder);
	}
	
	public function get devices():Array
	{
		return _devices;
	}
	
	// Used for sorting the devices from grid view.
	public function sort(sortBy:String, sortOrder:String):void
	{
		if (devices != null)
		{
			if (sortBy == SortTypes.BY_NAME || sortBy == SortTypes.BY_TYPE)
			{ 
				if (sortOrder == SortTypes.ORDER_DESC)
					devices.sortOn(sortBy, Array.DESCENDING);
				else
					devices.sortOn(sortBy);
			}
			else
			{
				if (sortOrder == SortTypes.ORDER_DESC)
					devices.sortOn(sortBy, Array.DESCENDING|Array.NUMERIC);
				else
					devices.sortOn(sortBy, Array.NUMERIC);
			}
			
			selectedSortBy = sortBy;
			selectedSortOrder = sortOrder;
			
			dispatchEvent(new Event("devicesChanged"));
		}
	}
}
}