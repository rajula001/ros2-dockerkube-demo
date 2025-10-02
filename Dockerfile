FROM ros:jazzy-ros-base

# Install demo nodes + CycloneDDS RMW plugin
RUN apt-get update && apt-get install -y --no-install-recommends \
    ros-jazzy-demo-nodes-cpp \
    ros-jazzy-rmw-cyclonedds-cpp \
 && rm -rf /var/lib/apt/lists/*

# Keep traffic on loopback and ensure both containers are on the same domain
ENV ROS_LOCALHOST_ONLY=1
ENV RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
ENV ROS_DOMAIN_ID=42

ENTRYPOINT ["/ros_entrypoint.sh"]
CMD ["bash"]

