package com.stylefeng.guns.core.beetl;

import com.stylefeng.guns.core.util.ToolUtil;
import org.beetl.ext.spring.BeetlGroupUtilConfiguration;

public class BeetlConfiguration extends BeetlGroupUtilConfiguration {

	@Override
	public void initOther() {

		groupTemplate.registerFunctionPackage("shiro", new ShiroExt());
		
		// 这样在 beetl 视图就可以使用 Java 类 里面的代码了 比如 ：    @if(tool.getKaptchaOnOff() == true){ 
		groupTemplate.registerFunctionPackage("tool", new ToolUtil());

	}

}
