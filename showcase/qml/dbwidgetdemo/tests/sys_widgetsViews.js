include ("./utilities.js");
include ("./list_view_validation.js");

var timer = 1500;

testcase = {

initTestCase: function ()
	      {
		      // unlock & start application
		      qtuitest.checkActiveWindow = false;
		      qtuitest.autoTerminate = false;
		      connectApplication();
		      unlock();
		      wait(animationTime);
		      select("DB Widget Demo"); 
		      var stack = findWidget("qmlid", "stack");
		      verify(stack.length>1);
		      testcase.pageStack = stack[1];
		      waitForStack();
		      wait(animationTime);
	      },
cleanupTestCase: function ()
		 {
			 lock();
			 wait(timer);
		 },

init: function ()
      {
	      wait(timer);
      },

cleanup: function ()
	 {
		 wait(timer);
	 },

gridViewFlow: function ()
	      {
		      //Opens GridView
		      wait(3 * animationTime);
		      var gridLabel = findLabel("GridView");
		      mouseClick(gridLabel);
		      wait(animationTime);
		      
		      //Validate page content
		      pullScreenDown();			
		      wait(3 * animationTime);
		      goBack();
	      },
listViewFlow: function ()
	      {
		      //Opens ListView
		      wait(3 * animationTime);
		      var listLabel = findLabel("ListView");
		      mouseClick(listLabel);
		      wait(animationTime);

		      //Validate page content
		      validateListView();

		      goBack();
		      wait(animationTime);
	      },
pathViewFlow: function ()
	      {
			skip("Path View UI - Skipped.", SkipSingle);
		      /*
			 Commented code shold be uncomment after fixing path 
			 view UI
			 Page verification should be added.
			 goBack();
			 wait(animationTime);
		       */
	      },
singleViewFlow: function ()
	      {
		      //Opens SingleView
		      wait(3 * animationTime);
		      var singleLabel = findLabel("SingleView");
		      mouseClick(singleLabel);
		      wait(animationTime);

		      //Validate page content
		      wait(3 * animationTime);
		      goBack();
		      wait(animationTime);
	      }
}
