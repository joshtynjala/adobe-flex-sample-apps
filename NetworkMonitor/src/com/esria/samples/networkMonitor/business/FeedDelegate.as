/*
* Delegate for the feed Consumer for pushed data.
*/

package com.esria.samples.networkMonitor.business
{
import com.adobe.cairngorm.business.ServiceLocator;
import mx.messaging.Consumer;
import mx.messaging.events.MessageEvent;
import mx.rpc.IResponder;
import mx.messaging.events.MessageFaultEvent;
	
public class FeedDelegate
{
	private var _responder:IResponder;
	private var _service:Consumer;
	
	public function FeedDelegate(r:IResponder)
	{     
		_service = ServiceLocator.getInstance().getConsumer(Services.FEED);
		_responder = r;
		_service.addEventListener(MessageEvent.MESSAGE, _responder.result);
		_service.addEventListener(MessageFaultEvent.FAULT, _responder.fault);
	}
	
	// Subscribes to the feed.
	public function subscribe():void
	{  
		_service.subscribe();
	}
	
	// Unsubscribes to the feed.
	public function unsubscribe():void
	{  
		_service.unsubscribe();
	}
}
}