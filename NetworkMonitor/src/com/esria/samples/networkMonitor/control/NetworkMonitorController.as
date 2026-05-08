/*
* FrontController class for the NetworkMonitor app.
*/

package com.esria.samples.networkMonitor.control
{
import com.adobe.cairngorm.control.FrontController;
import com.esria.samples.networkMonitor.command.GetDeviceDetailCommand;
import com.esria.samples.networkMonitor.command.GetDevicesCommand;
import com.esria.samples.networkMonitor.command.GetFeedStatusCommand;
import com.esria.samples.networkMonitor.command.SetFeedStatusCommand;
import com.esria.samples.networkMonitor.command.SetViewCommand;
import com.esria.samples.networkMonitor.command.SortDevicesCommand;
import com.esria.samples.networkMonitor.command.SubscribeToFeedCommand;
import com.esria.samples.networkMonitor.event.GetDeviceDetailEvent;
import com.esria.samples.networkMonitor.event.GetDevicesEvent;
import com.esria.samples.networkMonitor.event.GetFeedStatusEvent;
import com.esria.samples.networkMonitor.event.SetFeedStatusEvent;
import com.esria.samples.networkMonitor.event.SetViewEvent;
import com.esria.samples.networkMonitor.event.SortDevicesEvent;
import com.esria.samples.networkMonitor.event.SubscribeToFeedEvent;

public class NetworkMonitorController extends FrontController
{
	public function NetworkMonitorController()
	{
		addCommand(GetFeedStatusEvent.GET_FEED_STATUS, GetFeedStatusCommand);
		addCommand(SetFeedStatusEvent.SET_FEED_STATUS, SetFeedStatusCommand);
		addCommand(GetDevicesEvent.GET_DEVICES, GetDevicesCommand);
		addCommand(SetViewEvent.SET_VIEW, SetViewCommand);
		addCommand(SortDevicesEvent.SORT_DEVICES, SortDevicesCommand);
		addCommand(SubscribeToFeedEvent.SUBSCRIBE_TO_FEED, SubscribeToFeedCommand);
		addCommand(GetDeviceDetailEvent.GET_DEVICE_DETAIL, GetDeviceDetailCommand);
	}
}
}