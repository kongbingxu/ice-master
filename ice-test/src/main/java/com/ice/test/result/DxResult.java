package com.ice.test.result;

import com.ice.core.annotation.IceField;
import com.ice.core.annotation.IceNode;
import com.ice.core.context.IceRoam;
import com.ice.core.leaf.roam.BaseLeafRoamResult;
import com.ice.test.service.SendService;
import io.netty.util.internal.StringUtil;
import lombok.Data;
import lombok.EqualsAndHashCode;
import org.springframework.beans.factory.annotation.Autowired;

/**
 * @author waitmoon
 */
@Data
@EqualsAndHashCode(callSuper = true)
@IceNode(name = "推送电销", desc = "手机号推送电销")
public class DxResult extends BaseLeafRoamResult {

    @Override
    protected boolean doRoamResult(IceRoam roam) {
        String cell = roam.getMulti("cell");
        if(StringUtil.isNullOrEmpty(cell)){
            return false;
        }
        System.out.println(String.format("把手机号：【%s】推送值电销",cell));
        return true;
    }
}
