/*
* Value object used to store alert total data for a device.
*/

package com.esria.samples.networkMonitor.vo
{
// Create a mapping to the Java object.
[RemoteClass(alias="com.esria.samples.networkMonitor.vo.AlertTotal")]

public class AlertTotal
{
	public var type:String;
	public var total:Number;
}
}