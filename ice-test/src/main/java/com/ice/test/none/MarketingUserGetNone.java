package com.ice.test.none;

import com.ice.core.annotation.IceNode;
import com.ice.core.context.IceRoam;
import com.ice.core.leaf.roam.BaseLeafRoamNone;
import com.ice.test.entity.MarketingUser;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.extern.slf4j.Slf4j;
import org.springframework.cglib.beans.BeanMap;

@Data
@Slf4j
@EqualsAndHashCode(callSuper = true)
@IceNode(name = "获取代运营数据", desc = "获取代运营数据")
public class MarketingUserGetNone extends BaseLeafRoamNone {



    @Override
    protected void doRoamNone(IceRoam roam) {
        MarketingUser marketingUser = new MarketingUser();
        marketingUser.setCell("13562019066");
        marketingUser.setCustNum("A");
        marketingUser.setExtendInfo("{\"userType\":\"促申完\"}");
        marketingUser.setUserType("促申完");
        BeanMap beanMap = BeanMap.create(marketingUser);
        roam.putAll(beanMap);
    }
}
