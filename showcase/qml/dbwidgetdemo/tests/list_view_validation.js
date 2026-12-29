
include ("./utilities.js");

//Validates Contacts image
function validateContactImage(imageBox, imageName)
{
	var imagePath = "file:///opt/mt/applications/dbwidgetdemo/images/";
	imagePath += imageName + ".png";
	var images = findByProperty( "child_of", imageBox );
	var source = getProperty(images[0], "source").toString();
	compare( source, imagePath, "Contact image is not correct" );
}

//Validates Contacts info
function validateContactInfo(infoBox, firstname, surename, phone)
{
	var labels = findByProperty( "child_of", infoBox );
	var name = getProperty(labels[0], "text").toString();
	var expectedName = firstname + ", " + surename;
	compare( name, expectedName, "Contact full name is not correct" );
	var actualPhone = getProperty(labels[1], "text").toString();
	var expectedPhone = "Phone: tel: " + phone;
	compare( actualPhone, expectedPhone, 
					"Contact phone number is not correct" );
}

//Validates Contacts details 
function validateContactItem(autoLineWidget, firstname, surename, phone, image)
{
	var baseWidgets = findByProperty( "child_of", autoLineWidget );
	verify(baseWidgets.length == 1, "Invalid AutoLineWidget object");
	var itemsList= findByProperty( "child_of",  baseWidgets[0]);
	validateContactImage(itemsList[1], image);
	validateContactInfo(itemsList[2], firstname, surename, phone );
}

//Validates Message image
function validateMessageImage(imageBox)
{
	var imagePath = "file:///opt/mt/imports/com/nokia/widgets/images/";
	imagePath += "conversation.png";
	var images = findByProperty( "child_of", imageBox );
	var source = getProperty(images[0], "source").toString();
	compare( source, imagePath, "Message image is not correct" );
}

//Validates Message info
function validateMessageInfo(infoBox, contact, text)
{
	var labels = findByProperty( "child_of", infoBox );
	var actualContact= getProperty(labels[0], "text").toString();
	compare( actualContact, contact, "Contact is not correct" );
	if (labels.length > 2 ) {
		var actualText = getProperty(labels[1], "text").toString();
		compare( actualText, text, "Message text is not correct" );
	} else {
		compare( text, "", "Message text is not correct");
	}
}

//Validates Message details
function validateMessageItem(autoLineWidget, contact, text)
{
	var baseWidgets = findByProperty( "child_of", autoLineWidget );
	verify(baseWidgets.length == 1, "Invalid AutoLineWidget object");
	var itemsList= findByProperty( "child_of",  baseWidgets[0]);
	validateMessageImage(itemsList[1]);
	validateMessageInfo(itemsList[2], contact, text);
}

//Validates Calendar image
function validateCalendarImage(imageBox)
{
	var imagePath = "file:///opt/mt/applications/dbwidgetdemo/images/";
	imagePath += "calendar_icon.png";
	var images = findByProperty( "child_of", imageBox );
	verify(images.length != 0);
	var source = getProperty(images[0], "source").toString();
	compare( source, imagePath, "Calendar image is not correct" );
}

//Validates Calendar info
function validateCalendarInfo(infoBox, text)
{
	var labels = findByProperty( "child_of", infoBox );
	verify(labels.length != 0);
	var actualContact= getProperty(labels[0], "text").toString();
	compare( actualContact, text, "Calendar message is not correct" );
}

//Validates Calendar details
function validateCalendarItem(autoLineWidget, text)
{
	var baseWidgets = findByProperty( "child_of", autoLineWidget );
	verify(baseWidgets.length == 1, "Invalid AutoLineWidget object");
	var itemsList= findByProperty( "child_of",  baseWidgets[0]);
	verify(itemsList.length == 3, "Invalid BaseLineWidget object");
	validateCalendarImage(itemsList[1]);
	validateCalendarInfo(itemsList[2], text);
}

//Validates Emails image
function validateEmailImage(imageBox)
{
	var imagePath = "file:///opt/mt/imports/com/nokia/widgets/images/";
	imagePath += "contact.png";
	var images = findByProperty( "child_of", imageBox );
	var source = getProperty(images[0], "source").toString();
	compare( source, imagePath, "Email image is not correct" );
}

//Validates Emails info
function validateEmailInfo(infoBox, contact, text)
{
	var labels = findByProperty( "child_of", infoBox );
	var actualContact = getProperty(labels[0], "text").toString();
	compare( actualContact, contact, "Email contact is not correct" );
	var actualText = getProperty(labels[1], "text").toString();
	compare( actualText, text, "Email text is not correct" );
}

//Validates Emails details 
function validateEmailItem(autoLineWidget, contact, text)
{
	var baseWidgets = findByProperty( "child_of", autoLineWidget );
	verify(baseWidgets.length == 1, "Invalid AutoLineWidget object");
	var itemsList= findByProperty( "child_of",  baseWidgets[0]);
	validateEmailImage(itemsList[1]);
	validateEmailInfo(itemsList[2], contact, text );
}

//Validates Images image
function validateImageImage(imageBox)
{
	var imagePath = "file:///opt/mt/applications/dbwidgetdemo/images/";
	imagePath += "demo.png";
	var images = findByProperty( "child_of", imageBox );
	var source = getProperty(images[0], "source").toString();
	compare( source, imagePath, "Image image is not correct" );
}

//Validates Images info
function validateImageInfo(infoBox, title, date)
{
	var labels = findByProperty( "child_of", infoBox );
	var actualTitle = getProperty(labels[0], "text").toString();
	compare( actualTitle, title, "Image title is not correct" );
}

//Validates Images details 
function validateImageItem(autoLineWidget, title)
{
	var baseWidgets = findByProperty( "child_of", autoLineWidget );
	verify(baseWidgets.length == 1, "Invalid AutoLineWidget object");
	var itemsList= findByProperty( "child_of",  baseWidgets[0]);
	verify(itemsList.length == 3, "Invalid BaseLineWidget object" );
	validateImageImage( itemsList[1]);
	validateImageInfo( itemsList[2], title );
}

//Validates Videos image
function validateVideoImage(imageBox)
{
	var imagePath = "file:///opt/mt/applications/dbwidgetdemo/images/";
	imagePath += "demo.png";

	//Currently video source is empty.
	imagePath = "";

	var images = findByProperty( "child_of", imageBox );
	verify(images.length != 0);
	var source = getProperty(images[0], "source").toString();
	compare( source, imagePath, "Video image is not correct" );
}

//Validates Videos info
function validateVideoInfo(infoBox, title)
{
	var labels = findByProperty( "child_of", infoBox );
	verify(labels.length != 0);
	var actualTitle = getProperty(labels[0], "text").toString();
	compare( actualTitle, title, "Video title is not correct" );
}

//Validates Videos details 
function validateVideoItem(autoLineWidget, title)
{
	var baseWidgets = findByProperty( "child_of", autoLineWidget );
	verify(baseWidgets.length == 1, 
			"Invalid AutoLineWidget object" );
	var itemsList= findByProperty( "child_of",  baseWidgets[0]);
	validateVideoImage( itemsList[1]);
	validateVideoInfo( itemsList[2], title );
}

//Validates Applications image
function validateApplicationImage(imageBox, image)
{
	var imagePath = "file:///opt/mt/applications/";
	imagePath += image + "/icon.png";
	var images = findByProperty( "child_of", imageBox );
	var source = getProperty(images[0], "source").toString();
	compare( source, imagePath, "Application image is not correct" );
}

//Validates Applications info
function validateApplicationInfo(infoBox, title)
{
	var labels = findByProperty( "child_of", infoBox );
	var actualTitle = getProperty(labels[0], "text").toString();
	compare( actualTitle, title, "Application title is not correct" );
	var actualType = getProperty(labels[1], "text").toString();
	compare( actualType, "Application", 
				"Application type item missing" );
}

//Validates Application items
function validateApplicationItem(autoLineWidget, title, image)
{
	var baseWidgets = findByProperty( "child_of", autoLineWidget );
	if ( baseWidgets.length != 0 ) {
		verify(baseWidgets.length == 1, 
				"Invalid AutoLineWidget object" );
		var itemsList= findByProperty( "child_of",  baseWidgets[0]);
		validateApplicationImage( itemsList[1], image );
		validateApplicationInfo( itemsList[2], title );
	}
}

//Validates AutoLineWidget
function validateAutoLineWidget(autoLineWidget, index) {
	switch(index) {
		case 0: {
			validateContactItem( autoLineWidget, 
					"Williams", "Christopher", 
					"+358501234567", "face1");
			break;
		} case 1: {
			validateMessageItem( autoLineWidget, 
					"Contact not found", 
				"Okay, it just came to my mind that pe..." );
					
			break;
		} case 2: {
			validateMessageItem( autoLineWidget, 
					"Contact not found", "" );
			break;
		} case 3: {
			validateCalendarItem ( autoLineWidget, 
					"Office meeting");
			break;
		} case 4: {
			validateCalendarItem ( autoLineWidget, 
					"Call the bank");
			break;
		} case 5: {
			validateEmailItem( autoLineWidget, 
					"Williams Christopher", 
					"Phone: tel: +358501234567" );
			break;
		} case 6: {
			validateImageItem( autoLineWidget, 
					"Demo Image" );
			break;
		} case 7: {
			validateVideoItem( autoLineWidget, 
					"Demo Video");
			break;
		} case 9: {
			validateApplicationItem( autoLineWidget, 
					"Accounts", "accounts");
			break;
		} case 10: {
			validateApplicationItem( autoLineWidget, 
					"Calendar", "calendar");
			break;
		} case 11: {
			validateApplicationItem( autoLineWidget, 
					"Call", "call");
			break;
		} case 12: {
			validateApplicationItem( autoLineWidget, 
					"Camera", "camera");
			break;
		} case 13: {
			validateApplicationItem( autoLineWidget, 
					"Clock", "clock");
			break;
		}
	}
}

// Returns the video demo field index
function findVieoFieldIndex(autoLineList2)
{
	for(var item = 0; item < autoLineList2.length; item++) {
		var baseWidgets = findByProperty( "child_of", 
							autoLineList2[item] );
		if (baseWidgets.length == 0) {
			continue;
		}
		var itemsList= findByProperty( "child_of",  baseWidgets[0]);
		for(var i = 0; i < itemsList.length; i++) {
			var items = findByProperty( "child_of",  itemsList[i]);
			for(var j = 0; j < items.length; j++) {
				var widget = items[j];
				if (getProperty(widget, "qmltype").toString() 
								== "Label") {
					var name = 
					getProperty(widget, "text").toString();
					if (name == "Demo Video") {
						return item;	
					}
				}
			}
		}
	}
	verify(false, "Video Demo field is not found");
	return -1;
}

//Validates list view content
function validateListView() {
	var viewList = findWidget("qmltype", "WidgetListView");
	var autoLineList1 = findWidget("qmltype", "AutoLineWidget");
	var autoLineList1Size = autoLineList1.length;
	for(var item = 0; item < autoLineList1Size; item++) {
		validateAutoLineWidget(autoLineList1[item], item);
	}
	pullScreenDown();
	var autoLineList2 = findWidget("qmltype", "AutoLineWidget");
	var videoIndex = findVieoFieldIndex(autoLineList2);
	for(var item = videoIndex; item < autoLineList2.length; item++) {
		var index = item + autoLineList1Size - videoIndex;
		validateAutoLineWidget(autoLineList2[item], index);
	}
	wait(3 * animationTime);
}
