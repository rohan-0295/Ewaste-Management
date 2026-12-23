pragma solidity ^0.8.20;

import "@openzeppelin/contracts/access/AccessControl.sol";
contract RoleManager is AccessControl{
  bytes32 public constant REGULATOR_ROLE = keccak256("REGULATOR_ROLE");// oversees the whole operation and is allowed to approve and hand out badges to producer consumer and recycler
  bytes32 public constant PRODUCER_ROLE = keccak256("PRODUCER_ROLE"); // register the mew products in the blockchain so they can be tracked later
  bytes32 public constant COLLECTOR_ROLE = keccak256("COLLECTOR_ROLE");//logs than an item is collected and is on the way
  bytes32 public constant RECYCLER_ROLE = keccak256("RECYCLER_ROLE"); // marks the item as recycled completing the lifecycle

  constructor(){
    _grantRole(DEFAULT_ADMIN_ROLE,msg.sender);
    _grantRole(REGULATOR_ROLE,msg.sender);
    
    _setRoleAdmin(PRODUCER_ROLE,REGULATOR_ROLE);
    _setRoleAdmin(COLLECTOR_ROLE,REGULATOR_ROLE);
    _setRoleAdmin(RECYCLER_ROLE,REGULATOR_ROLE);
  }
}