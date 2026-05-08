/*
* Used to retrieve the feed status.
*/

package com.esria.samples.networkMonitor.event
{
import com.adobe.cairngorm.control.CairngormEvent;

public class GetFeedStatusEvent extends CairngormEvent
{
	// Event type.
	public static const GET_FEED_STATUS:String = "getFeedStatus";

	public function GetFeedStatusEvent()
	{
		super(GET_FEED_STATUS);
	}
}
}