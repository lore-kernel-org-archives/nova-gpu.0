Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796604990;
	b=N8Vu1ZMLb7lwrQOPmbDAODkLvYkRETvgJIXPzq4m4yFex7WE1viEi4N1yanZy7of2gh1
	 OIEJGqMwXBngUESK5SuxYmXE62C19WYRa8qo2DBvXRfGGT8oDgC5znS1e0f7zg4nAFlzF
	 rWze6W8a0/4MgYO+YmqvUJq3p2uUfrs/QVlYcG/ghXCqpTMDvQqgS06w0dAuj/vfGDMNt
	 58lRONfUJU9Gpiw8pq8EiM4Q12wKdwi4flTIDKFo/STql34B3X9PAXQQ4YVDAQAfQ+Zfj
	 Leksg1+gJ68ZNuZM0KRDbRbyuQpyTiX9Rwt7araA/bsznMHQm1bXzqs+by6z8lJrvmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796604990;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SxBlv/BbDFVPVOV2n8NlYoom0Rp1KmtzaU5sFsRpe/Y=;
	b=V5Hff9T3jhH+UabqcREM3rdDa3fD70pYWJwxiPj3aibzE+pR6uQk7qIebJhPwz386yCj
	 Q9RnzwVQliexsA97arz1C8/o8Dcuz19RiywKocQeXI81Ma1ZChG+8z9vqP0u68IFehZ68
	 LJyWkaugyrBNZlF65vNZ+DmUr65Ybmp1iBPzOoSC6f9LbJgy4W2sR59LOBMd1HpoSBS2D
	 f6Y4vVg8UGeZqpzdxSpniCpOVlkt3NGajemRmTibsIJ+t8HNgJe7Ohdm1OrDcVZlVIjT3
	 8RQR0L7u0miP2P92yRxmChweiIp/fHAc6z6z6ijQd9NJK/B/laWutKeq8V4jJJOdv7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8AdjJBc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C2EE606A31F
	for <nova-gpu@lists.linux.dev>; Mon,  7 Dec 2026 00:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8AdjJBc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796604990;
	b=mzFMPuBQGKa4jgpHUQELL8GXpLOiaBtLXEk1m+AIj/JcdFRj5EaoMiIk0rDXpaBjTTzg
	 sYBxKXJVSyMRPRIa7PXn2//pzhlv+1NXeyUIt7cXiIqExnjfB8QmNgLa6w2/VX+MUYF6W
	 kVxeZ/BtJnt7JD6dcK6Q6/JD9v7ZBwefBpBjSeMLgviI3B8PNoBM8itTC++/wHyesdLkN
	 222rNk4vrvd1L6PeOV58lEbRKHo6tSRifYDjIqIrYfiPoznoyAsRF+TtJn9IJN4vJwoPZ
	 dSSzR/8GsVUvWVXlzCYKugzUaKD3zkpIB90062rez6vg18gv/AMx/bEDIVrW9Wt9iCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796604990;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SxBlv/BbDFVPVOV2n8NlYoom0Rp1KmtzaU5sFsRpe/Y=;
	b=YlcLdE8AklrUTQLhb9cLoArw0It5lgjn+VsAXRbl+Eg/8InjHSIpjueoC9l6wM5mxLpz
	 GFFcC5S3q4rBDHJ8lEgedmLgytPPS4BE587nL0oQ9MndDvtEj9wfPvuJHO4KvvAnlawSk
	 F4kqcAGV2MGyWY5civl8KljB/cPHiPKlVCx+QAf6ZI5YB/7Se3qF0o4uinN5CouzaoPoC
	 AAjNH86I5fuhzBggTvhhw2zAxCYG3n8dGbbaGl4MzI8cdxLJUVEOzPzMu5/Cj+VO/4Mqh
	 a5iRV0u9BuQsPvXy7NyXy6V1htnKHMZChJcLBWJO5jgMh9myOlBLnNscaYVSot0Rwbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 915EF1F00A10;
	Mon,  7 Dec 2026 00:56:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796604990;
	bh=SxBlv/BbDFVPVOV2n8NlYoom0Rp1KmtzaU5sFsRpe/Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=B8AdjJBc/Clq7/cF1vALziEmYg5XIyrPmIbMHGOQYlN4j99T0zSRPTFv09+TTP61U
	 Xs3sW82sIR6g8nX7yVKtziLuJkqh0N0hopgaydHP0IxBQTROLwXRhw3WwcwSUl4x/F
	 9iZ6KxiXcaq+VVJQdWQ9HRlA7pxpm3Xpf2Z7CKw46LrT1jr8FeKwoBvtidC0B/DAI6
	 VgyAgenmsQRHx8n4ueXT7hRsWpa5GWjst2Jdy2zn6rCTU4+5Cs6zAgHljq4ANZjdRe
	 aoOdqnpyLJoY06qVaG+48Pg/BvDIirJg7Mufu9AEySePsQTxYfajoXX3ic5ozR85aT
	 4agtaK1I5ds5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 210D550A1E;
	Mon,  7 Dec 2026 00:56:29 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Mon, 07 Dec 2026 10:56:19 +1000
Subject: [PATCH v5 3/3] nova-core: only bind to GPUs when explicitly
 requested
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-nova-nouveau-gsp-v5-3-44e7c28a72a5@redhat.com>
References: <20261207-nova-nouveau-gsp-v5-0-44e7c28a72a5@redhat.com>
In-Reply-To: <20261207-nova-nouveau-gsp-v5-0-44e7c28a72a5@redhat.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 nova-gpu@lists.linux.dev, Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3465; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=X0m++rZUsT0izqDHPFnWUhwSMPSz1hgLfehvsYhxDc4=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrFgQ7EThax9EQXqccyZOT1siakVBbpK6xkU17L
 soeF+n2l6WJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCaxYEOwAKCRAMdPNZecSG
 vr9SD/99Wl8YbLF9L2PxX6LlGWbq0Wy0lIG28X7DGo8SYJiO9AjCZqz1X08ClZX43jmc3Z/9Wf2
 /Nuh5AT1h2/B9zvHwK+JFSnzCyySWM2yWUp9XAiVcjPjDWHnHmqCwnHU0Oa4jz7BMOaZOjJNbTz
 WRqkn6ej9EH3mfzKVuWJJnhiZsAYwXmrdVpnQ/YvcF9IW1+dA7q3BOEtNGOR1LqMj8OswD15DUD
 C7/Sc6wOuIJiVC3GguzBmixhWR1Ev7jdvhHkPAClzmDQBbfVlsI3j/OFHWSXtGRBwN3Q++AgViT
 W7uzs02yjWZ/sFOfgwqcqsOAK51Lj404SVelGK5N8YVkda9Kxqp6IRei81nSLgQWvT3/yb5SMrB
 EkNJovSs7vN6yHxJaBm6AWmWzCMD7ttS4XvISJnZlpekMyWFdvAhmMej9AgvNDzYT/rqm/X05El
 I9QL08nrm8nCBmdcIMiBvp/8HDqoUyCKKjWtu2zV+QnGSGR0v10yX+5TlUmYUtUS9lqqdJ+bUD7
 szxQ0DsOn7j2EDaAdQAOjtWLohQmytxquxQBWGIY4LdkzM2NTC3NFJ072YT7zVt4TgKGZZpzKeH
 IFBwPEKazhGVtE3XWVDmezS2XJ+Vfvld0r5Daman3OtVh/e46CED6J+MJfcz046b4YfusCCXvLs
 VUlC0DBL76gcksQ==
X-Developer-Key: i=airlied@redhat.com; a=openpgp;
 fpr=10A6D91DA1B05BD29F6DEBAC0C74F35979C486BE
X-Endpoint-Received: by B4 Relay for airlied@redhat.com/default with
 auth_id=1321
X-Original-From: Dave Airlie <airlied@redhat.com>
Reply-To: airlied@redhat.com
Content-Transfer-Encoding: 7bit

From: Dave Airlie <airlied@redhat.com>

nova-core currently binds to every NVIDIA GPU it supports
(GSP-capable, Turing and later GPUs), competing with nouveau for the
same devices.

Add a bind_gsp module parameter, defaulting to true unless nouveau is
built and configured to claim GSP-capable GPUs itself
(DRM_NOUVEAU_BIND_GSP, default Y). Unless binding is allowed, probe()
rejects the GPU with -ENODEV and leaves the device to other drivers,
such as nouveau. The PCI driver still registers, so module autoloading
via modalias keeps working when binding is disabled.

Configurations that do not build nouveau are unaffected: nova-core
binds automatically, as it is the only NVIDIA driver.

As nova-core is work in progress, the default (with nouveau built) is
to not bind at all. Developers can make nova-core the default NVIDIA
driver with nouveau's DRM_NOUVEAU_BIND_GSP=N, or boot with
nova-core.bind_gsp=1 on the kernel command line.

Signed-off-by: Dave Airlie <airlied@redhat.com>
---
 drivers/gpu/nova-core/driver.rs    |  4 ++++
 drivers/gpu/nova-core/nova_core.rs | 22 ++++++++++++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driver.rs
index bea1b1b0844c..89f53944597c 100644
--- a/drivers/gpu/nova-core/driver.rs
+++ b/drivers/gpu/nova-core/driver.rs
@@ -106,6 +106,10 @@ fn probe<'bound>(
         dev_dbg!(pdev, "Probe Nova Core GPU driver.\n");
 
         try_pin_init!(NovaCore {
+            _: {
+                crate::NovaCoreModule::check_bind_allowed(pdev)?;
+            },
+
             _: {
                 pdev.enable_device_mem()?;
                 pdev.set_master();
diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-core/nova_core.rs
index 84f777844592..f5481112d49e 100644
--- a/drivers/gpu/nova-core/nova_core.rs
+++ b/drivers/gpu/nova-core/nova_core.rs
@@ -4,6 +4,7 @@
 
 use kernel::{
     device,
+    device::Core,
     driver::Registration,
     pci,
     prelude::*,
@@ -68,6 +69,23 @@ pub(crate) fn debugfs_data<'a>(_dev: &'a device::Device<device::Bound>) -> &'a D
     }
 }
 
+impl NovaCoreModule {
+    /// Check whether nova-core is allowed to bind to GPUs.
+    ///
+    /// Binding is allowed by default unless nouveau is built and configured
+    /// to claim GSP-capable GPUs itself (DRM_NOUVEAU_BIND_GSP, default Y);
+    /// the `bind_gsp` module parameter can override this in both directions.
+    /// Otherwise, NVIDIA GPUs are left to other drivers, such as nouveau.
+    pub(crate) fn check_bind_allowed(pdev: &pci::Device<Core<'_>>) -> Result {
+        if crate::module_parameters::bind_gsp.value() {
+            return Ok(());
+        }
+
+        dev_info!(pdev, "Not binding to GPU; (bind_gsp=0)\n");
+        Err(ENODEV)
+    }
+}
+
 impl InPlaceModule for NovaCoreModule {
     fn init(module: &'static kernel::ThisModule) -> impl PinInit<Self, Error> {
         try_pin_init!(Self {
@@ -97,6 +115,10 @@ fn init(module: &'static kernel::ThisModule) -> impl PinInit<Self, Error> {
             default: false,
             description: "Keep the GSP-RM log buffers in debugfs after their GPU is unbound",
         },
+        bind_gsp: bool {
+            default: !cfg!(CONFIG_DRM_NOUVEAU) || !cfg!(CONFIG_DRM_NOUVEAU_BIND_GSP),
+            description: "Bind to GSP-capable GPUs, making nova-core the default NVIDIA driver",
+        },
     },
 }
 

-- 
2.56.1


