def get_techpack_modules(target, variant):
    if target != "canoe":
        return []

    # Reuse the DDK targets for this device. Names here are Bazel labels,
    # which can differ from the filenames emitted by the modules.
    packages = {
        "audio-kernel": ["modules"],
        "bt-kernel": ["bt_fm_swr", "btfm_slim_codec", "btfmcodec", "btpower", "radio-i2c-rtc6226-qca"],
        "camera-kernel": ["camera"],
        "data-kernel/drivers/smem-mailbox": ["smem_mailbox"],
        "dataipa": ["gsim", "ipam", "ipanetm"],
        "datarmnet": ["rmnet_core", "rmnet_ctl"],
        "datarmnet-ext/aps": ["aps"],
        "datarmnet-ext/mem": ["rmnet_mem"],
        "datarmnet-ext/offload": ["offload"],
        "datarmnet-ext/perf": ["perf"],
        "datarmnet-ext/perf_tether": ["perf_tether"],
        "datarmnet-ext/sch": ["sch"],
        "datarmnet-ext/shs": ["shs"],
        "datarmnet-ext/wlan": ["wlan"],
        "display-drivers": ["msm_drm"],
        "dsp-kernel": ["frpc-adsprpc"],
        "eva-kernel": ["eva_modules"],
        "graphics-kernel": ["msm_kgsl"],
        "mm-drivers/hfi_core": ["msm_hfi_core"],
        "mm-drivers/hw_fence": ["msm_hw_fence"],
        "mm-drivers/msm_ext_display": ["msm_ext_display"],
        "mm-drivers/sync_fence": ["sync_fence"],
        "mmrm-driver": ["mmrm_driver"],
        "securemsm-kernel": [
            "hdcp_qseecom_dlkm",
            "qce50_dlkm",
            "qcedev-mod_dlkm",
            "qcrypto-msm_dlkm",
            "qrng_dlkm",
            "smcinvoke_dlkm",
            "smmu_proxy_dlkm",
            "tmecom-intf_dlkm",
            "tz_log_dlkm",
        ],
        "spu-kernel": ["spcom", "spss_utils"],
        "synx-kernel": ["modules"],
        "video-driver": ["msm_video"],
        "wlan/platform": [
            "cnss2",
            "cnss_nl",
            "cnss_plat_ipc_qmi_svc",
            "cnss_prealloc",
            "cnss_utils",
            "icnss2",
            "wlan_firmware_service",
        ],
        "wlan/qcacld-3.0": ["qca_cld_kiwi-v2", "qca_cld_peach-v2", "qca_cld_wcn7750"],
    }
    stem = "{}_{}".format(target, variant)
    return [
        "//vendor/qcom/opensource/{}:{}_{}".format(package, stem, module)
        for package, modules in packages.items()
        for module in modules
    ] + [
        "//vendor/nxp/opensource/driver:{}_nxp-nci".format(stem),
        "//vendor/st/opensource/driver:{}_stm_nfc_i2c".format(stem),
        "//vendor/st/opensource/eSE-driver:{}_stm_st54se_gpio".format(stem),
    ]
