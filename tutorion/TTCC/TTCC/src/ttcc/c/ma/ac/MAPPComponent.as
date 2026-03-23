// Project TTCC
package ttcc.c.ma.ac {
	
	//{  import
	import org.jinanoimateydragoncat.utils.flow.agents.AbstractAgent;
	import ttcc.c.ma.AM;
	import ttcc.d.a.DUAppComponentCfg;
	import ttcc.d.a.DULayoutComponentInfo;
	import ttcc.LOG;
	//}  END OF import
	
	
	/**
	 * application component manager
	 * 
	 * 
	 * @created 19.06.2012 0:20
	 */
	public class MAPPComponent extends AM {
		
		//{  CONSTRUCTOR
		/**
		 * @param	bootPriority 0-highest, 100000 - initial (first)
		 */
		function MAPPComponent (name:String, id:String, bootPriority:int=100000, dependenciesList:Array=null) {
			super(name);
			cacheActionsNames(name);
			registerComponent(name, id, bootPriority, dependenciesList);
		}
		//}  END OF CONSTRUCTOR
		
		//{   service
		private static function registerComponent(agentName:String, componentID:String, bootPriority:int=100000, dependenciesList:Array=null):void {
			if (getComponentInfoByID(componentID)) {return;}
				s_list_componentInfo.push(new MAPPComponentInfo(
					agentName
					,componentID
					,bootPriority
					,dependenciesList
			));
		}
		public static function getComponentInfoByID(componentID:String):MAPPComponentInfo {
			for each(var i:MAPPComponentInfo in s_list_componentInfo) {
				if (i.getID()==componentID) {return i;}
			}
			return null;
		}
		/**
		 * MAPPComponentInfo
		 */
		private static const s_list_componentInfo:Array=[];
		
		//{  service actions id
		/**
		 * fill component cfg with default values if needed so
		 * data:DUAppComponentCfg
		 */
		public static const S_ID_A_CHECK_CFG:String='>ID_A_CHECK_CFG';
		private var ID_A_CHECK_CFG:String;
		/**
		 * store and apply cfg
		 * data:DUAppComponentCfg
		 */
		public static const S_ID_A_APPLY_CFG:String='>ID_A_APPLY_CFG';
		private var ID_A_APPLY_CFG:String;
		/**
		 * data:null
		 */
		public static const S_ID_A_RUN_COMPONENT:String='>ID_A_RUN_COMPONENT';
		private var ID_A_RUN_COMPONENT:String;
		/**
		 * data:DULayoutComponentInfo
		 */
		public static const S_ID_A_APPLY_WINDOW_SETTINGS:String='>S_ID_A_APPLY_WINDOW_SETTINGS';
		private var ID_A_APPLY_WINDOW_SETTINGS:String;
		//}  END OF service actions id
		
		//{  service events
		public static const S_ID_E_COMPONENT_IS_READY:String='>ID_E_COMPONENT_IS_READY';
		public static const S_ID_E_OPERATION_ERROR:String='>ID_E_OPERATION_ERROR';
		public static const S_ID_E_FAILED_TO_RUN_COMPONENT:String='>ID_E_FAILED_TO_RUN_COMPONENT';
		//}  END OF service events
		
		private function cacheActionsNames(name:String):void {
			ID_A_APPLY_CFG=name+S_ID_A_APPLY_CFG;
			ID_A_CHECK_CFG=name+S_ID_A_CHECK_CFG;
			ID_A_RUN_COMPONENT=name+S_ID_A_RUN_COMPONENT;
			ID_A_APPLY_WINDOW_SETTINGS=name+S_ID_A_APPLY_WINDOW_SETTINGS;
		}
		
		/**
		 * @param	action S_ID
		 * @return actionID+NAME
		 */
		protected final function getServiceActionName(action_SID:String):String {
			return get_name()+action_SID;
		}
		//}   END OF service
		
		//{   component	private
		protected function applyWindowSettings(a:DULayoutComponentInfo):void {
			//log(0,'applyWindowSettings>'+[a.get_id(),a.get_wx(),a.get_wy(),a.get_ww(),a.get_wh(),a.get_windowIsVisible()],0);
			if (cfg.getBoolean(ID_AC_CFG_P_WINDOW_PRESENT)) {
				window__setXYWH(
					a.get_wx()
					,a.get_wy()
					,a.get_ww()
					,a.get_wh()
				);
				window__setInitialVisibility(a.get_windowIsVisible());
			}
		}
		protected function runComponent():void {
			prepareBeforeStartup();
			window__prepare();
		}
		protected function checkCFG(cfg:DUAppComponentCfg):void {
			this.cfg=cfg;
		}
		protected function applyCFG(cfg:DUAppComponentCfg):void {
			this.cfg=cfg;
		}
		
		public function get_cfg():DUAppComponentCfg {return cfg;}
		private var cfg:DUAppComponentCfg;
		//}   END OF component private
		
		public override function listen(eventType:String, details:Object):void {
			super.listen(eventType, details);
			switch (eventType) {
			
			case ID_A_CHECK_CFG:
				checkCFG(details);
				break;
				
			case ID_A_APPLY_CFG:
				applyCFG(details);
				break;
				
			case ID_A_RUN_COMPONENT:
				runComponent();
				break;
				
			case ID_A_APPLY_WINDOW_SETTINGS:
				applyWindowSettings(details);
				break;
				
			}
		}
		
		public override function autoSubscribeEvents():Array {
			return [
				ID_A_CHECK_CFG
				,ID_A_APPLY_CFG
				,ID_A_RUN_COMPONENT
				,ID_A_APPLY_WINDOW_SETTINGS
			]
		}
		
		//{   override
		protected function prepareBeforeStartup():void {
			// override and place your code here
		}
		//}   END OF override
		
		//{   component configuration details: GUI
		/**
		 * component has main panel button
		 */
		public static const ID_AC_CFG_P_MPBUTTON_PRESENT:String='mp_button_present';
		public static const ID_AC_CFG_P_WINDOW_PRESENT:String='window_present';
		
		//{  window
		public static const ID_AC_CFG_P_WINDOW_IS_VISIBLE:String='window_is_visible';
		public static const ID_AC_CFG_P_W_X:String='wx';
		public static const ID_AC_CFG_P_W_Y:String='wy';
		public static const ID_AC_CFG_P_W_W:String='ww';
		public static const ID_AC_CFG_P_W_H:String='wh';		
		//}  END OF window
		
		//{  main panel
		/**
		 * main panel button is visible
		 */
		public static const ID_AC_CFG_P_MPBUTTON_IS_VISIBLE:String='mp_button_is_visible';
		//}  END OF main panel
		
		//}   END OF component configuration details: GUI
		
		//{   actions: window
		private function window__prepare():void {
			//configure window if present
			if (cfg.getBoolean(ID_AC_CFG_P_WINDOW_PRESENT)) {
				window__setXYWH(
					cfg.getNumber(ID_AC_CFG_P_W_X)
					,cfg.getNumber(ID_AC_CFG_P_W_Y)
					,cfg.getNumber(ID_AC_CFG_P_W_W)
					,cfg.getNumber(ID_AC_CFG_P_W_H)
				);
				window__setInitialVisibility(cfg.getBoolean(ID_AC_CFG_P_WINDOW_IS_VISIBLE));
			}
			//display main panel button if present & visible
			//log(0, 'display button for['+get_name()+'] :'+cfg.getBoolean(ID_AC_CFG_P_MPBUTTON_PRESENT)+'&&'+cfg.getBoolean(ID_AC_CFG_P_MPBUTTON_IS_VISIBLE),2);
			if (cfg.getBoolean(ID_AC_CFG_P_MPBUTTON_PRESENT)&&cfg.getBoolean(ID_AC_CFG_P_MPBUTTON_IS_VISIBLE)) {
				displayMPButton();
			}
		}
		
		/**
		 * display component main panel button
		 */
		protected function displayMPButton():void {
			// override and place your code here
		}
		protected function window__setXYWH(x:Number, y:Number, w:Number, h:Number):void {
			// override and place your code here
		}
		protected function window__setInitialVisibility(a:Boolean):void {
			// override and place your code here
		}
		//}   END OF actions: window
		
		//{   logging
		/**
		* @param	c channel id(see LOGGER)
			0-"R"
			1-"DT"
			2-"DS"
			3-"V"
			4-"OP"
			5-"NET"
			6-"AG"
			7-"AF"
		* @param	m msg
		* @param	l level
			0-INFO
			1-WARNING
			2-ERROR
		*/
		protected override function log(c:uint, m:String, l:uint=0):void {// flash develop code autocomplete bug
			LOG(c, m, l);
		}
		//}   END OF logging
		
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

