/*
* Used to subscribe to the Feed.
*/

package com.esria.samples.networkMonitor.event
{
import com.adobe.cairngorm.control.CairngormEvent;

public class SubscribeToFeedEvent extends CairngormEvent
{
	// Event type.
	public static const SUBSCRIBE_TO_FEED:String = "subscribeToFeed";
	
	public function SubscribeToFeedEvent()
	{
		super(SUBSCRIBE_TO_FEED);
	}
}
}