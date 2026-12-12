package afdx.simulations.networks.basicTwoEndSystem;

import afdx.end_system.EndSystem;
import afdx.switching.Switch;
import afdx.topology.Cable;

network basicTwoEndSystem
{
    parameters:

    types:

    submodules:
        // End Systems vector array
        ES[2]: afdx.end_system.EndSystem;

        // Grouped switches into a vector array of size 2 to satisfy getIndex()
        SwitchA[1]: afdx.switching.Switch {
            noOfPorts = 2;
        };
        SwitchB[1]: afdx.switching.Switch {
            noOfPorts = 2;
        };

        statistics: afdx.statistics.NetworkStatistics;
	
    connections:
        ES[0].ethPortA <--> afdx.topology.Cable <--> SwitchA[0].ethPort[0];
        SwitchA[0].ethPort[1] <--> afdx.topology.Cable <--> ES[1].ethPortA;
		
        ES[0].ethPortB <--> afdx.topology.Cable <--> SwitchB[0].ethPort[0];
        SwitchB[0].ethPort[1] <--> afdx.topology.Cable <--> ES[1].ethPortB;
}