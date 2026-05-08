/*
* Used to pass data when starting/stopping the feed.
*/

package com.esria.samples.networkMonitor.event
{
import com.adobe.cairngorm.control.CairngormEvent;

public class SetFeedStatusEvent extends CairngormEvent
{
	// Event type.
	public static const SET_FEED_STATUS:String = "setFeedStatus";
	
	// Start or stop the feed.
	public var state:Boolean;

	public function SetFeedStatusEvent(b:Boolean)
	{
		super(SET_FEED_STATUS);
		state = b;
	}
}
}