/*
* Updates the view based on an index. Views are network topology, type and grid.
*/

package com.esria.samples.networkMonitor.command
{
import com.adobe.cairngorm.commands.ICommand;
import com.adobe.cairngorm.control.CairngormEvent;
import com.esria.samples.networkMonitor.event.SetViewEvent;
import com.esria.samples.networkMonitor.model.NetworkMonitorModelLocator;

public class SetViewCommand implements ICommand
{
	public function execute(event:CairngormEvent):void
	{
		NetworkMonitorModelLocator.getInstance().application.selectedViewIndex = SetViewEvent(event).viewIndex;
	}
}
}