/*
* SequenceCommand which first gets a list of devices
* then gets the feed status, ie: whether or not it is running.
*/

package com.esria.samples.networkMonitor.command
{
import com.adobe.cairngorm.commands.ICommand;
import com.adobe.cairngorm.commands.SequenceCommand;
import com.adobe.cairngorm.control.CairngormEvent;
import com.esria.samples.networkMonitor.business.NetworkMonitorDelegate;
import com.esria.samples.networkMonitor.event.GetFeedStatusEvent;
import com.esria.samples.networkMonitor.model.NetworkMonitorModelLocator;
import mx.controls.Alert;
import mx.rpc.IResponder;

public class GetDevicesCommand extends SequenceCommand implements IResponder, ICommand
{
	public override function execute(event:CairngormEvent):void
	{
		var delegate:NetworkMonitorDelegate = new NetworkMonitorDelegate(this);	   
      	delegate.getDevices();
	}
	
	public function result(event:Object):void
	{      	
		NetworkMonitorModelLocator.getInstance().application.devices = event.result;
		executeNextCommand();
	}
	
	public function fault(event:Object):void
	{
		Alert.show("Unable to retrieve device list: " + event.toString());
	}
	
	public override function executeNextCommand():void
	{
		nextEvent = new GetFeedStatusEvent();
		super.executeNextCommand();
		nextEvent = null;
	}
}
}