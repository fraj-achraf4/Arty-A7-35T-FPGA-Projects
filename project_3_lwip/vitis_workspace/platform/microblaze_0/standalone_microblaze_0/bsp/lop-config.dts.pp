# 0 "C:\\Users\\fraj\\OneDrive\\Desktop\\PFE\\vivado\\project_1\\vitis_workspace\\platform\\microblaze_0\\standalone_microblaze_0\\bsp\\lop-config.dts"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "C:\\Users\\fraj\\OneDrive\\Desktop\\PFE\\vivado\\project_1\\vitis_workspace\\platform\\microblaze_0\\standalone_microblaze_0\\bsp\\lop-config.dts"

/dts-v1/;
/ {
        compatible = "system-device-tree-v1,lop";
        lops {
                lop_0 {
                        compatible = "system-device-tree-v1,lop,load";
                        load = "assists/baremetal_validate_comp_xlnx.py";
                };

                lop_1 {
                    compatible = "system-device-tree-v1,lop,assist-v1";
                    node = "/";
                    outdir = "C:/Users/fraj/OneDrive/Desktop/PFE/vivado/project_1/vitis_workspace/platform/microblaze_0/standalone_microblaze_0/bsp";
                    id = "module,baremetal_validate_comp_xlnx";
                    options = "microblaze_0 C:/Users/fraj/Vitis/2024.2/data/embeddedsw/ThirdParty/sw_services/lwip220_v1_1/src C:/Users/fraj/OneDrive/Desktop/PFE/vivado/project_1/vitis_workspace/_ide/.wsdata/.repo.yaml";
                };

        };
    };
