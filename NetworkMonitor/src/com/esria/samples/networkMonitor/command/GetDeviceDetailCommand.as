/*
* Retrieves device detail after a user clicks on a Thumb.
*/

package com.esria.samples.networkMonitor.command
{
import com.adobe.cairngorm.commands.ICommand;
import com.adobe.cairngorm.control.CairngormEvent;
import com.esria.samples.networkMonitor.business.NetworkMonitorDelegate;
import com.esria.samples.networkMonitor.event.GetDeviceDetailEvent;
import com.esria.samples.networkMonitor.model.NetworkMonitorModelLocator;
import mx.controls.Alert;
import mx.rpc.IResponder;

public class GetDeviceDetailCommand implements IResponder, ICommand
{
	public function execute(event:CairngormEvent):void
	{
		var delegate:NetworkMonitorDelegate = new NetworkMonitorDelegate(this);	   
      	delegate.getDeviceDetail(GetDeviceDetailEvent(event).id);
	}
	
	public function result(event:Object):void
	{
		NetworkMonitorModelLocator.getInstance().application.selectedDevice = event.result;
	}
	
	public function fault(event:Object):void
	{
		Alert.show("Unable to retrieve device detail.");
	}
}
}