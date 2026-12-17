# 2026-05-15T21:56:21.379149100
import vitis

client = vitis.create_client()
client.set_workspace(path="hls_3_final")

vitis.dispose()

