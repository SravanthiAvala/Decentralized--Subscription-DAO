// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract DecentralizedSubscriptionDAO {
    struct Subscription {
        uint256 id;
        address subscriber;
        uint256 startTime;
        uint256 endTime;
        bool isActive;
    }

    uint256 public subscriptionPrice = 0.01 ether;
    uint256 public subscriptionDuration = 30 days;
    uint256 private subscriptionCounter = 0;

    mapping(address => Subscription) public subscriptions;

    event Subscribed(address indexed user, uint256 id, uint256 startTime, uint256 endTime);
    event Cancelled(address indexed user, uint256 id);

    // ✅ Function 1: Subscribe to DAO
    function subscribe() external payable {
        require(msg.value == subscriptionPrice, "Incorrect subscription price");
        require(!subscriptions[msg.sender].isActive, "Already subscribed");

        subscriptionCounter++;
        subscriptions[msg.sender] = Subscription({
            id: subscriptionCounter,
            subscriber: msg.sender,
            startTime: block.timestamp,
            endTime: block.timestamp + subscriptionDuration,
            isActive: true
        });

        emit Subscribed(msg.sender, subscriptionCounter, block.timestamp, block.timestamp + subscriptionDuration);
    }

    // ✅ Function 2: Check if user is active subscriber
    function isActiveSubscriber(address user) public view returns (bool) {
        Subscription memory sub = subscriptions[user];
        if (sub.isActive && block.timestamp <= sub.endTime) {
            return true;
        }
        return false;
    }

    // ✅ Function 3: Cancel Subscription
    function cancelSubscription() external {
        require(subscriptions[msg.sender].isActive, "No active subscription");
        subscriptions[msg.sender].isActive = false;

        emit Cancelled(msg.sender, subscriptions[msg.sender].id);
    }
}

