/*
* Delegate for the networkMonitor RemoteObject.
*/

package com.esria.samples.networkMonitor.business
{
import com.adobe.cairngorm.business.ServiceLocator;
import mx.rpc.IResponder;

public class NetworkMonitorDelegate
{
	private var _responder:IResponder;
	private var _service:Object;
	
	public function NetworkMonitorDelegate(r:IResponder)
	{     
		_service = ServiceLocator.getInstance().getService(Services.NETWORK_MONITOR);
		_responder = r;
	}

	// Returns the status of whether or not the feed is running.
	public function getFeedStatus():void
	{  
		var call:Object = _service.getFeedStatus();
		call.addResponder(_responder);
	}
	
	// Starts and stops the feed.
	public function setFeedStatus(b:Boolean):void
	{
		var call:Object;
		if (b)
			call = _service.startFeed();
		else
			call = _service.stopFeed();
		
		call.addResponder(_responder);
	}

	// Returns a list of devices.
	public function getDevices():void
	{  
		var call:Object = _service.getDevices();
		call.addResponder(_responder);
	}
	
	// Returns the detail for a device.
	public function getDeviceDetail(id:String):void
	{  
		var call:Object = _service.getDeviceDetail(id);
		call.addResponder(_responder);
	}
}
}
