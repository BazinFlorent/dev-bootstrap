# Valeurs Helm du NVIDIA Device Plugin, rendues par install-device-plugin.sh.
# Time-slicing : le GPU physique est annoncé ${NVIDIA_GPU_REPLICAS} fois sous
# nvidia.com/gpu, pour que plusieurs pods (par exemple plusieurs serveurs de
# modèles) se le partagent. La mémoire n'est PAS isolée entre eux : chaque
# workload doit borner la sienne (vLLM : --gpu-memory-utilization).
# NVIDIA_GPU_REPLICAS=1 revient à un GPU entier par pod.
config:
  default: default
  map:
    default: |-
      version: v1
      sharing:
        timeSlicing:
          renameByDefault: false
          failRequestsGreaterThanOne: true
          resources:
          - name: nvidia.com/gpu
            replicas: ${NVIDIA_GPU_REPLICAS}
