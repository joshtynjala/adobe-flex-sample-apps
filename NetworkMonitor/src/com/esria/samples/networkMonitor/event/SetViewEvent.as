/*
* Used to pass data when setting the application view.
*/

package com.esria.samples.networkMonitor.event
{
import com.adobe.cairngorm.control.CairngormEvent;

public class SetViewEvent extends CairngormEvent
{
	// Event type.
	public static const SET_VIEW:String = "setView";
	
	// The index of the view to show. This should match a value in ApplicationViews.
	public var viewIndex:Number;

	public function SetViewEvent(n:Number)
	{
		super(SET_VIEW);
		viewIndex = n;
	}
}
}