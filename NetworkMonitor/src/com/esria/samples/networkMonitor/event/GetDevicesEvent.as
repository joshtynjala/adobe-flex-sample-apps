/*
* Used to retrieve the list of devices.
*/

package com.esria.samples.networkMonitor.event
{
import com.adobe.cairngorm.control.CairngormEvent;

public class GetDevicesEvent extends CairngormEvent
{
	// Event type.
	public static const GET_DEVICES:String = "getDevices";
	
	public function GetDevicesEvent()
	{
		super(GET_DEVICES);
	}
}
}