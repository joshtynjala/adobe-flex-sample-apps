/*
* Returns the status of the feed, ie: whether or not it is running.
*/

package com.esria.samples.networkMonitor.command
{
import com.adobe.cairngorm.commands.ICommand;
import com.adobe.cairngorm.control.CairngormEvent;
import com.esria.samples.networkMonitor.business.NetworkMonitorDelegate;
import com.esria.samples.networkMonitor.model.NetworkMonitorModelLocator;
import mx.controls.Alert;
import mx.rpc.IResponder;

public class GetFeedStatusCommand implements IResponder, ICommand
{
	public function execute(event:CairngormEvent):void
	{
		var delegate:NetworkMonitorDelegate = new NetworkMonitorDelegate(this);	   
      	delegate.getFeedStatus();
	}
	
	public function result(event:Object):void
	{
		NetworkMonitorModelLocator.getInstance().application.feedRunning = event.result;
	}
	
	public function fault(event:Object):void
	{
		Alert.show("Unable to get feed status.");
	}
}
}