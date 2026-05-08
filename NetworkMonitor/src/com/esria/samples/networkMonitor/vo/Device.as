/*
*  Value object used to store device data.
*/

package com.esria.samples.networkMonitor.vo
{
// Create a mapping to the Java object.
[RemoteClass(alias="com.esria.samples.networkMonitor.vo.Device")]

public class Device
{
	public static const TYPE_ICON:String = "icon";
	public static const TYPE_SWITCH:String = "switch";
	public static const TYPE_SERVER:String = "server";
	public static const TYPE_ROUTER:String = "router";
	
	public var id:String;					// Device id.
	public var name:String;					// Device name.
	public var type:String;					// Device type, if type equals "icon" only an icon will show without data.
											// Valid values are icon, switch, server and router.
	public var typeName:String;				// Name for the type of device, ex: a VOIP monitor is the type name for a type of server.
	public var iconUrl:String;				// Used only when type equals "icon"
	public var cpu:Number;					// CPU consumption as a percent, not used if type equals "icon".
	public var memory:Number;				// Memory consumption as a percent, not used if type equals "icon".
	public var x:Number;					// Used only for the network topology view.
	public var y:Number;					// Used only for the network topology view.
	public var connections:Array;			// Array of id strings.
	public var location:String;				// Physical city location of the device.
	public var responseTime:String;			// In milliseconds.
	public var admin:String;				// Name of the administrator.
	public var deviceEvents:Array;			// Array of DeviceEvent objects.	
	public var alertTotals:Array;			// Array of AlertTotal objects.
	public var averageMemoryByMonth:Array;	// Array of memory averages.
	
	private var _incoming:Number;
	private var _outgoing:Number;
	
	// The following properties are not used but are included in order to force the classes to be compiled.
	private var __device:Device;
	private var __event:DeviceEvent;
	private var __alertTotal:AlertTotal;
	
	// Incoming traffic in GBs, not used if type equals "icon".
	// Need to use a set/get to round the numbers otherwise extra digits are added to the decimal by the player.
	public function set incoming(i:Number):void
	{
		_incoming = Math.round(i * 100) / 100;
	}
	
	public function get incoming():Number
	{
		return _incoming;
	}
	
	// Outgoing traffic in GBs, not used if type equals "icon".
	// Need to use a set/get to round the numbers otherwise extra digits are added to the decimal by the player.
	public function set outgoing(i:Number):void
	{
		_outgoing = Math.round(i * 100) / 100;
	}
	
	public function get outgoing():Number
	{
		return _outgoing;
	}
}
}