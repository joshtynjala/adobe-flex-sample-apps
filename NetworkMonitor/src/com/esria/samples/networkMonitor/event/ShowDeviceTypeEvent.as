/*
* Used to pass data when hiding or showing a device type.
*/

package com.esria.samples.networkMonitor.event
{
import com.adobe.cairngorm.control.CairngormEvent;

public class ShowDeviceTypeEvent extends CairngormEvent
{
	// Event type.
	public static const SHOW_DEVICE_TYPE:String = "showDeviceType";
	
	// Type of device. This should match a type value from Device.
	public var deviceType:String;
	// Specifies whether or not to show a type of device.
	public var show:Boolean;
	
	function ShowDeviceTypeEvent(deviceType:String, show:Boolean)
	{
		super(SHOW_DEVICE_TYPE, true);
		this.deviceType = deviceType;
		this.show = show;
	}
}
}