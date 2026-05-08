/*
* Value object used to store event data for a device.
*/

package com.esria.samples.networkMonitor.vo
{
// Create a mapping to the Java object.
[RemoteClass(alias="com.esria.samples.networkMonitor.vo.DeviceEvent")]

public class DeviceEvent
{
	public var date:Number; 		// Milliseconds since the Epoch.
	public var description:String;	// Description of the event.
}
}