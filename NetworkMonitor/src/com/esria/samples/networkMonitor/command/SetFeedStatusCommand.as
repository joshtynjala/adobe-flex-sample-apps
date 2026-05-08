/*
* Starts and stops the feed server.
*/

package com.esria.samples.networkMonitor.command
{
import com.adobe.cairngorm.commands.ICommand;
import com.adobe.cairngorm.control.CairngormEvent;
import com.esria.samples.networkMonitor.business.NetworkMonitorDelegate;
import com.esria.samples.networkMonitor.event.SetFeedStatusEvent;
import com.esria.samples.networkMonitor.model.NetworkMonitorModelLocator;
import mx.controls.Alert;
import mx.rpc.IResponder;

public class SetFeedStatusCommand implements IResponder, ICommand
{
	public function execute(event:CairngormEvent):void
	{
		var delegate:NetworkMonitorDelegate = new NetworkMonitorDelegate(this);	   
      	delegate.setFeedStatus(SetFeedStatusEvent(event).state);
	}
	
	public function result(event:Object):void
	{
		NetworkMonitorModelLocator.getInstance().application.feedRunning = event.result;
	}
	
	public function fault(event:Object):void
	{
		Alert.show("Unable to start feed server.");
	}
}
}