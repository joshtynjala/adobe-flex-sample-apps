/*
* Subscribes a client to a feed.
*/

package com.esria.samples.networkMonitor.command
{
import com.adobe.cairngorm.commands.ICommand;
import com.adobe.cairngorm.control.CairngormEvent;
import com.esria.samples.networkMonitor.business.FeedDelegate;
import com.esria.samples.networkMonitor.model.NetworkMonitorModelLocator;
import mx.messaging.events.MessageEvent;
import mx.controls.Alert;
import mx.rpc.IResponder;

public class SubscribeToFeedCommand implements IResponder, ICommand
{
	public function execute(event:CairngormEvent):void
	{
		var delegate:FeedDelegate = new FeedDelegate(this);	   
      	delegate.subscribe();
	}
	
	public function result(event:Object):void
	{
		var e:MessageEvent = MessageEvent(event);
		NetworkMonitorModelLocator.getInstance().application.devices = e.message.body as Array;
	}
	
	public function fault(event:Object):void
	{
		Alert.show("Unable to subscribe to feed.");
	}
}
}