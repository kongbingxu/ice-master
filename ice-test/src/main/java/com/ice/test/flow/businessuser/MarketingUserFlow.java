package com.ice.test.flow.businessuser;

import com.ice.core.annotation.IceField;
import com.ice.core.annotation.IceIgnore;
import com.ice.core.annotation.IceNode;
import com.ice.core.context.IcePack;
import com.ice.core.context.IceRoam;
import com.ice.core.leaf.roam.BaseLeafRoamFlow;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.extern.slf4j.Slf4j;

@Data
@Slf4j
@EqualsAndHashCode(callSuper = true)
@IceNode(name = "代运营数据条件判断",desc = "代运营数据的字段筛选")
public class MarketingUserFlow extends BaseLeafRoamFlow {

    @IceField(name = "场景字段")
    private String key;

    @IceField(name = "场景值")
    private String value;

    @IceIgnore
    private String testIgnore;

    @Override
    protected boolean doRoamFlow(IceRoam roam) {
        String userType = roam.getMulti(key);
        if(value.equals(userType)){
            System.out.println(String.format("满足条件判断【%s】",userType));
            return true;
        }
        System.out.println(String.format("不满足条件判断【%s】",userType));
        return false;
    }


}
