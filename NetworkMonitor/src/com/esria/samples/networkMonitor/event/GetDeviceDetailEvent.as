/*
* Used to pass data when retrieving device detail.
*/

package com.esria.samples.networkMonitor.event
{
import com.adobe.cairngorm.control.CairngormEvent;

public class GetDeviceDetailEvent extends CairngormEvent
{
	// Event type.
	public static const GET_DEVICE_DETAIL:String = "getDeviceDetail";
	
	// Device id.
	public var id:String;
	
	public function GetDeviceDetailEvent(id:String)
	{
		super(GET_DEVICE_DETAIL);
		
		this.id = id;
	}
}
}