package com.ice.core.leaf.roam;

import com.ice.core.context.IcePack;
import com.ice.core.context.IceRoam;
import com.ice.core.leaf.pack.BaseLeafPackFlow;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * @author waitmoon
 */
@Data
@EqualsAndHashCode(callSuper = true)
public abstract class BaseLeafRoamFlow extends BaseLeafPackFlow {

    @Override
    protected boolean doPackFlow(IcePack pack) {

        boolean b = doRoamFlow(pack.getRoam());
        return b;

    }

    /*
     * process leaf flow with roam
     */
    protected abstract boolean doRoamFlow(IceRoam roam);
}
