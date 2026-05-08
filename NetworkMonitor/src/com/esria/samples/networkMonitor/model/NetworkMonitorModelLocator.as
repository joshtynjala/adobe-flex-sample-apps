/*
* ModelLocator singleton used for the NetworkMonitor app.
*/

package com.esria.samples.networkMonitor.model
{
import com.adobe.cairngorm.model.ModelLocator;
	
[Bindable]
public class NetworkMonitorModelLocator implements ModelLocator
{
	public var application:Application;
	
	private static var _modelLocator:NetworkMonitorModelLocator;
	
	public function NetworkMonitorModelLocator() 
	{	
		if (_modelLocator != null)
			throw new Error("Only one NetworkMonitorModelLocator instance should be instantiated");
		
		application = new Application();
	}
	
	public static function getInstance():NetworkMonitorModelLocator 
	{
		if (_modelLocator == null)
			_modelLocator = new NetworkMonitorModelLocator();
		
		return _modelLocator;
	}
}
}
