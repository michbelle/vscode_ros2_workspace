docker run -it \
        --network=host \
        --cap-add=SYS_PTRACE \
        --security-opt=seccomp:unconfined \
        --security-opt=apparmor:unconfined \
        --volume=/tmp/.X11-unix:/tmp/.X11-unix:rw \
        --volume=/mnt/wslg:/mnt/wslg \
        --ipc=host \
        --volume=/run/user/1000:/run/user/1000 \
        -e DISPLAY=$DISPLAY \
        -e XAUTHORITY=$XAUTHORITY \
        -e WAYLAND_DISPLAY=$WAYLAND_DISPLAY \
        -e XDG_RUNTIME_DIR=$XDG_RUNTIME_DIR \
        -e PULSE_SERVER=$PULSE_SERVER \
        -e LIBGL_ALWAYS_SOFTWARE=1 \
        --user ros \
        test \
        bash
        
        
        
        // "--runtime=nvidia"