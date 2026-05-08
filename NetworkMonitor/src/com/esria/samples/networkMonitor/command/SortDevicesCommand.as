/*
* Sorts the list of devices by calling application.sort().
*/

package com.esria.samples.networkMonitor.command
{
import com.adobe.cairngorm.commands.ICommand;
import com.adobe.cairngorm.control.CairngormEvent;
import com.esria.samples.networkMonitor.event.SortDevicesEvent;
import com.esria.samples.networkMonitor.model.NetworkMonitorModelLocator;

public class SortDevicesCommand implements ICommand
{
	public function execute(event:CairngormEvent):void
	{
		var e:SortDevicesEvent = SortDevicesEvent(event);
		NetworkMonitorModelLocator.getInstance().application.sort(e.sortBy, e.sortOrder);
	}
}
}