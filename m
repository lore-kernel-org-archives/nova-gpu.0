Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179839;
	b=KwD/hlA14wSlyjy03I3zeGDX1U+1fjv2xWC70qgYnan4udfdr9531Y5w00PV7oPP4k4e
	 c4cDOmAW/KIQZMJxxJsRqvXLLuMl2QCy5d+lXInk/qcCBewusMnObP1K525ezjpH5Kr5W
	 lxu5WR2OEJcz3lMv0gfQBBXkZf7G/pj08XL4RQ7k0RFRrN6ZCVwrokfQm80yL3Y5wKYK0
	 3fORBEo7hg8RiFl4P4a0ojuVnhFQD6aS3dkXEWP0vaslgzpYBb2NjlQGdswq3FXmjZvQC
	 bhg4El1yNYdSFGkhk2x8cLeaJZH2ys0nnJDVkiJpWSIxAj5mfT2ZnwniovYostSF30g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ix1LnQwilHZl5HnqwyP4+wFKjMmpFZok8osVB7f05hY=;
	b=Upbvm7MbPxol3K0VVnbQamEt6bpGvVj0GJRS8GGxN7vJNF+XxLBdEVZmVT20nGGajeOJ
	 jTHxbeI5g4Rej4imQ2v11rE/4v+t28b3rQP+GqPc6JiLxxd6iV1Tg7p4ZfdaC3GuLzaqW
	 g0r8Jn6bVLIVO7vBUIEbcJPsxx5iOBnUFcQoxT+B5AHShTvBk3HDtgW5sjIQjabkLI9eq
	 sd6IQ3JA15Mv9RFh9GIQFgh0Pg8yAkiod2C6FN3aF+Ngpo0HneMfBnTu5qNr0/qcAazhX
	 fBgy+uiIEpPrgfLVuYVIdR89FRhSRDs+5LyZLuV0oTwUUJyr9W9ReSxqFI0vZILEvXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNVhtta5;
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA0C606A323
	for <nova-gpu@lists.linux.dev>; Wed,  2 Dec 2026 02:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA0C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNVhtta5
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7d2e14babc8so7340036137.2
        for <nova-gpu@lists.linux.dev>; Tue, 01 Dec 2026 18:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796179837; x=1796784637; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ix1LnQwilHZl5HnqwyP4+wFKjMmpFZok8osVB7f05hY=;
        b=eNVhtta5RywRRMaHJQyR1KzNrRQstQDbyKViZgp7YHCNguBZa8eDSDaWWpJr3je9wB
         m9cDACBMkz14Ydyst88aH6vWyLkwR1O/17mYOJnVMHOKzpwJyIsZUTO6w/RB9NYwtYsH
         LbFo7jvcXPiaClzbaaX9mbGXFV1RESDfEpieqX8OJUFyDwHIz+8kcV35X6+JxazlO5qx
         p9DG+0I/ta+quhBw1q2VCx+sEhiW+hkg1HXXj6OIrz0dtjWdemiJswoU1FF5SfIBXSOL
         OSYbv48fj9RWXEZ7X0yx9PApkrO3rth62G4eFmkOD1DGTOr+zpaseMJmcXkHI0pFnkbQ
         meQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179837; x=1796784637;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ix1LnQwilHZl5HnqwyP4+wFKjMmpFZok8osVB7f05hY=;
        b=LZ4SHOBpSX7HYHky6qgpsxHjzOTY97qOeR2hf3eSsaqckYWnHhlb5uuN22tPDXU58w
         GilHiyOxLZsCugYlgDDTKgbKJTcc1Cr+EeD1TMZZEKd2rcSC8/8Crez3fHmL7VGo/x68
         Cva0DYTvolDhrKITGzYSbnSjfn/E8radQDRc9cyl7P18PGqZqmKGpNkdf6bmEjzsapTi
         eE5OLmASeGMjyg8k2XUF/UWBLy+w1EgAq9zBsbiC7QfVOBUdwxEEzfgbC0C/gk/yTJgS
         HxSiDqn7kkJgA0A3cN3RIp++N0YlTg+3C4y7yMW7NciWrecTIR7jiUYK08ECd4nvYFqL
         neIg==
X-Forwarded-Encrypted: i=1; AL+hErFFpLpqStjx5Oxchk5B7f23NRuKsm0UgHUgb/iGk9OjtpfGNQGQ94KkxEc9zegNFzi0VuaUhq5fxw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8+hksva0ReChDb4ZyGJEOuzUqGmxJGXMthcC6Ty/RSiBNFEVBt
	+baieQ8pozyj8QaXPDmEtweU9n107Gi/2FbQ46S17fu1xNPxuBKB34A0
X-Gm-Gg: AZFdTZftpmLFobO/UllDrFT8ohu8KPAzGXAFAC1XPgkn4r+2TOk2JFkqi65l8PBANBW
	9079vorOzz6LEuEfNsDei1/T73mHYb4PBvyEPnWJbE5idclQpvd3/BrFkDfxX+V79JvSMH2+P05
	qBtuPZlysfUSDSIhFDVJSU9kbNWoT87XC9asvCuv8NmzXUOHfOOhEVqI23MNA9Zh9xudPk9au90
	QF/ptHAA65a4UNztOidqutJq4XPAAEjVLpMImmUXOQQv6gcy7S3cX6T7/i5HVw6SEqDUTr0d8w8
	k3f2v0v1ENBpNHryZV9vcayMSNTJVT9CKTn1h/EYhH26uAMDQvyfs5GuNHMx9BjMOwRPsepuH40
	RzU51T/2kGMCICrKos/BhgIsU5vmY8kQtXPhR/7mMZwT82uxrZGRznGDZY57jfz+ok/Hil3GJ2z
	NiCz8xOJEtVS1F+BBzDJGgtowFjiOAnwtRwZZJ62hec9yZim8fP5cBsnjc/645s8Q5crY0InDDC
	A91FNoED8ajpuC/udTvEZ0x6YjDAFVSNVOYQ+E+eotaK7xc7n26Zrc1SV2yRlQO8gBpXzgAnD3R
	SX945zsORIThpJSwGB4S1muC8eLiOZUe550ol6hTiWj1hA5km50aRxBt4UwVutCoJW4F+fUQmHv
	TntBnzz7F2oMkEr4jQbuBthE=
X-Received: by 2002:a67:e713:0:b0:7d2:7827:c03 with SMTP id ada2fe7eead31-7d7395ee47amr25533385137.25.1796179836346;
        Tue, 01 Dec 2026 18:50:36 -0800 (PST)
Received: from fedora.tail32f8bf.ts.net (201-189-218-205.fo.baf.movistar.cl. [201.189.218.205])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e81cee49sm41444266137.8.2026.12.01.18.50.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:50:35 -0800 (PST)
From: =?UTF-8?q?Agust=C3=ADn=20Pereira?= <agustin.pereira.ro@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Miguel Ojeda <ojeda@kernel.org>,
	nova-gpu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Agust=C3=ADn=20Pereira?= <agustin.pereira.ro@gmail.com>
Subject: [RFC PATCH v2] gpu: nova-core: gsp: retain debugfs logs on teardown and capture logpmu
Date: Tue,  1 Dec 2026 21:50:27 -0500
Message-ID: <20261202025028.43497-1-agustin.pereira.ro@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently nova-core exposes the GSP-RM logging buffers (`loginit`,
`logintr`, and `logrm`) via a `debugfs::Scope` tied to `Gsp`. When
`Gsp::boot()` fails during `probe()` or when the device is unbound, the
scope is dropped immediately and its `debugfs` entries are removed,
making post-mortem inspection of firmware boot failures impossible. In
addition, `UCODE_LIBOS_PRINT` events from the PMU are silently discarded
by the command queue, so no `logpmu` buffer is captured or exposed.

Move the GSP logging infrastructure into a dedicated `gsp::logs` module
and address both gaps:

- Capture `MsgFunction::UcodeLibOsPrint` events in `handle_event()`
  before advancing the queue read pointer, validating the
  `rpc_ucode_libos_print_v1e_08` header (PMU engine class `0xf3d722` and
  payload size `<= GSP_PAGE_SIZE`) and storing the latest dump in a
  mutex-protected `PmuLogBuffer` exposed as `logpmu` in `debugfs`.
- Add a boolean `keep_gsp_logging` module parameter (default `false`) and
  a module-scoped `RETAINED_LOGS` global mutex. Relying on `debugfs::Scope`
  dropping its `debugfs` directory entry before its inner `LogBuffers`,
  `LogBuffers::drop` validates each DMA buffer's put pointer
  (`1 <= pp < LOG_BUFFER_SIZE / size_of::<u64>()`) and snapshots any
  non-empty buffers (including `logpmu`) into regular kernel memory
  (`KVVec<u8>`) before re-publishing them under
  `/sys/kernel/debug/nova-core` until module unload or a subsequent
  `probe()` of the same device.
- Add KUnit unit tests (`nova_core_gsp_logs`) covering put-pointer
  validation, ring-wraparound PMU event capture, zero-padding on shorter
  subsequent dumps, and rejection of malformed events without clobbering
  existing data.

Testing:
- Compiled `drivers/gpu/nova-core.o` and `drivers/gpu/nova-drm.o` with
  `LLVM=1 W=1 CLIPPY=1` (`CONFIG_RUST=y`, `CONFIG_NOVA_CORE=m`,
  `CONFIG_DRM_NOVA=m`) under both (`CONFIG_DEBUG_FS=y`, `CONFIG_KUNIT=y`,
  `CONFIG_NOVA_CORE_SELFTESTS=y`) and (`CONFIG_DEBUG_FS=n`,
  `CONFIG_KUNIT=n`, `CONFIG_NOVA_CORE_SELFTESTS=n`) with zero warnings.
- Verified formatting with `rustfmt --check` and patch style with
  `scripts/checkpatch.pl`.
- Tested on NVIDIA GeForce RTX 4070 Laptop GPU (AD106M, Ada, rev a.1)
  with r570.144 TLV firmware on 7.4.0-rc5: verified non-empty `loginit`,
  `logintr`, `logrm`, and `logpmu` capture, bit-for-bit identical SHA-256
  checksums across PCI `unbind` with `keep_gsp_logging=1`, clean re-bind
  without `EEXIST`, and clean module unload.

This change was drafted with the assistance of an AI coding assistant.

Signed-off-by: Agustín Pereira <agustin.pereira.ro@gmail.com>
---
Changes in v2:
- Use FromBytes::from_bytes_copy() in PmuLogBuffer::capture_event() to avoid
  alignment failures on the stack buffer (reported by Sashiko AI review).
- Replace RETAINED_LOGS.lock().clear() with *RETAINED_LOGS.lock() = KVec::new()
  in DebugfsRootGuard::drop() so the KVec backing buffer is freed on module
  unload (reported by Sashiko AI review).
- Tested on real hardware: NVIDIA GeForce RTX 4070 Laptop GPU (AD106M, Ada,
  rev a.1, r570.144 TLV firmware) on 7.4.0-rc5; verified non-empty loginit,
  logintr, logrm, and logpmu capture, bit-for-bit identical SHA-256 across
  PCI unbind, clean re-bind without EEXIST, and clean module unload.

 drivers/gpu/nova-core/gsp.rs                  | 121 ++---
 drivers/gpu/nova-core/gsp/cmdq.rs             |  46 +-
 drivers/gpu/nova-core/gsp/fw.rs               |  36 ++
 .../gpu/nova-core/gsp/fw/r570_144/bindings.rs |   7 +
 drivers/gpu/nova-core/gsp/logs.rs             | 450 ++++++++++++++++++
 drivers/gpu/nova-core/nova_core.rs            |  56 ++-
 drivers/gpu/nova-core/sbuffer.rs              |   1 -
 7 files changed, 627 insertions(+), 90 deletions(-)
 create mode 100644 drivers/gpu/nova-core/gsp/logs.rs

diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index dda58095f40b..69c332bba739 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -12,18 +12,16 @@
         CoherentView,
         DmaAddress, //
     },
-    io::{
-        io_project,
-        io_write,
-        Io, //
-    },
+    io::io_write,
     pci,
-    prelude::*, //
+    prelude::*,
+    sync::Arc, //
 };
 
 pub(crate) mod cmdq;
 pub(crate) mod commands;
 mod fw;
+pub(crate) mod logs;
 mod regs;
 mod sequencer;
 
@@ -46,7 +44,12 @@
     gpu::Chipset,
     gsp::{
         cmdq::Cmdq,
-        fw::GspArgumentsPadded, //
+        fw::GspArgumentsPadded,
+        logs::{
+            LogBuffer,
+            LogBuffers,
+            PmuLogBuffer, //
+        }, //
     },
     num,
     vgpu::VgpuManager, //
@@ -77,10 +80,6 @@ pub(crate) fn dev(&self) -> &'gpu device::Device<device::Bound> {
     }
 }
 
-/// Number of GSP pages to use in a RM log buffer.
-const RM_LOG_BUFFER_NUM_PAGES: usize = 0x10;
-const LOG_BUFFER_SIZE: usize = RM_LOG_BUFFER_NUM_PAGES * GSP_PAGE_SIZE;
-
 /// Array of page table entries, as understood by the GSP bootloader.
 #[repr(C)]
 #[derive(FromBytes, IntoBytes)]
@@ -101,66 +100,26 @@ fn init(view: CoherentView<'_, Self>, start: DmaAddress) -> Result<()> {
     }
 }
 
-/// The logging buffers are byte queues that contain encoded printf-like
-/// messages from GSP-RM.  They need to be decoded by a special application
-/// that can parse the buffers.
-///
-/// The 'loginit' buffer contains logs from early GSP-RM init and
-/// exception dumps.  The 'logrm' buffer contains the subsequent logs. Both are
-/// written to directly by GSP-RM and can be any multiple of GSP_PAGE_SIZE.
-///
-/// The physical address map for the log buffer is stored in the buffer
-/// itself, starting with offset 1. Offset 0 contains the "put" pointer (pp).
-/// Initially, pp is equal to 0. If the buffer has valid logging data in it,
-/// then pp points to index into the buffer where the next logging entry will
-/// be written. Therefore, the logging data is valid if:
-///   1 <= pp < sizeof(buffer)/sizeof(u64)
-struct LogBuffer<'a>(Coherent<'a, [u8; LOG_BUFFER_SIZE]>);
-
-impl<'a> LogBuffer<'a> {
-    /// Creates a new `LogBuffer` mapped on `dev`.
-    fn new(dev: &'a device::Device<device::Bound>) -> Result<Self> {
-        let obj = Self(Coherent::zeroed(dev, GFP_KERNEL)?);
-
-        let start_addr = obj.0.dma_address();
-
-        let pte_view = io_project!(
-            obj.0,
-            [build: size_of::<u64>()..][build: ..RM_LOG_BUFFER_NUM_PAGES * size_of::<u64>()]
-        )
-        .try_cast::<PteArray<RM_LOG_BUFFER_NUM_PAGES>>()?;
-        PteArray::init(pte_view, start_addr)?;
-
-        Ok(obj)
-    }
-}
-
-struct LogBuffers<'a> {
-    /// Init log buffer.
-    loginit: LogBuffer<'a>,
-    /// Interrupts log buffer.
-    logintr: LogBuffer<'a>,
-    /// RM log buffer.
-    logrm: LogBuffer<'a>,
-}
-
 /// GSP runtime data.
 #[pin_data]
 pub(crate) struct Gsp<'gsp> {
     /// Libos arguments.
     pub(crate) libos: Coherent<'gsp, [LibosMemoryRegionInitArgument]>,
-    /// Log buffers, optionally exposed via debugfs.
-    #[pin]
-    logs: debugfs::Scope<LogBuffers<'gsp>>,
     /// Command queue.
+    ///
+    /// Declared before `logs` so the command queue drops its handle to the PMU
+    /// log buffer before `logs` snapshots and tears down its `debugfs` entries.
     #[pin]
     pub(crate) cmdq: Cmdq<'gsp>,
+    /// Log buffers, optionally exposed via `debugfs` and retained on teardown.
+    #[pin]
+    logs: debugfs::Scope<LogBuffers<'gsp>>,
     /// RM arguments.
     rmargs: Coherent<'gsp, GspArgumentsPadded>,
 }
 
 impl<'gsp> Gsp<'gsp> {
-    // Creates an in-place initializer for a `Gsp` manager for `pdev`.
+    /// Creates an in-place initializer for a [`Gsp`] manager for `pdev`.
     pub(crate) fn new(
         pdev: &'gsp pci::Device<device::Bound>,
         bar: Bar0<'gsp>,
@@ -171,12 +130,17 @@ pub(crate) fn new(
             let loginit = LogBuffer::new(dev)?;
             let logintr = LogBuffer::new(dev)?;
             let logrm = LogBuffer::new(dev)?;
+            let logpmu = Arc::pin_init(PmuLogBuffer::new(), GFP_KERNEL)?;
+
+            // Remove any retained post-mortem log directory for this device
+            // before publishing the live `debugfs` entries.
+            crate::clear_retained_logs_for(dev.name());
 
             // Initialise the logging structures. The OpenRM equivalents are in:
             // _kgspInitLibosLoggingStructures (allocates memory for buffers)
             // kgspSetupLibosInitArgs_IMPL (creates pLibosInitArgs[] array)
             Ok(try_pin_init!(Self {
-                cmdq <- Cmdq::new(dev, bar),
+                cmdq <- Cmdq::new(dev, bar, logpmu.clone()),
                 rmargs: Coherent::init(dev, GFP_KERNEL, GspArgumentsPadded::new(&cmdq))?,
                 libos: {
                     let mut libos = CoherentBox::zeroed_slice(
@@ -185,34 +149,31 @@ pub(crate) fn new(
                         GFP_KERNEL,
                     )?;
 
-                    libos.init_at(0, LibosMemoryRegionInitArgument::new("LOGINIT", &loginit.0))?;
-                    libos.init_at(1, LibosMemoryRegionInitArgument::new("LOGINTR", &logintr.0))?;
-                    libos.init_at(2, LibosMemoryRegionInitArgument::new("LOGRM", &logrm.0))?;
+                    libos.init_at(
+                        0,
+                        LibosMemoryRegionInitArgument::new("LOGINIT", loginit.dma_coherent()),
+                    )?;
+                    libos.init_at(
+                        1,
+                        LibosMemoryRegionInitArgument::new("LOGINTR", logintr.dma_coherent()),
+                    )?;
+                    libos.init_at(
+                        2,
+                        LibosMemoryRegionInitArgument::new("LOGRM", logrm.dma_coherent()),
+                    )?;
                     libos.init_at(3, LibosMemoryRegionInitArgument::new("RMARGS", rmargs))?;
 
                     libos.into()
                 },
                 logs <- {
-                    let log_buffers = LogBuffers {
-                        loginit,
-                        logintr,
-                        logrm,
-                    };
-
-                    #[allow(static_mut_refs)]
-                    // SAFETY: `DEBUGFS_ROOT` is created before driver registration and cleared
-                    // after driver unregistration, so no probe() can race with its modification.
-                    //
-                    // PANIC: `DEBUGFS_ROOT` cannot be `None` here.  It is set before driver
-                    // registration and cleared after driver unregistration, so it is always
-                    // `Some` for the entire lifetime that probe() can be called.
-                    let log_parent: &debugfs::Dir = unsafe { crate::DEBUGFS_ROOT.as_ref() }
-                        .expect("DEBUGFS_ROOT not initialized");
+                    let log_buffers = LogBuffers::new(dev, loginit, logintr, logrm, logpmu);
+                    let log_parent = crate::debugfs_root();
 
                     log_parent.scope(log_buffers, dev.name(), |logs, dir| {
-                        dir.read_binary_file(c"loginit", &logs.loginit.0);
-                        dir.read_binary_file(c"logintr", &logs.logintr.0);
-                        dir.read_binary_file(c"logrm", &logs.logrm.0);
+                        dir.read_binary_file(c"loginit", logs.loginit.dma_coherent());
+                        dir.read_binary_file(c"logintr", logs.logintr.dma_coherent());
+                        dir.read_binary_file(c"logrm", logs.logrm.dma_coherent());
+                        dir.read_binary_file(c"logpmu", &logs.logpmu);
                     })
                 },
             }))
diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gsp/cmdq.rs
index 1b2f346a237f..f29625ee6910 100644
--- a/drivers/gpu/nova-core/gsp/cmdq.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq.rs
@@ -26,6 +26,7 @@
             Read,
             Write, //
         },
+        Arc,
         Mutex, //
     },
     time::{
@@ -56,6 +57,7 @@
             MsgqTxHeader,
             GSP_MSG_QUEUE_ELEMENT_SIZE_MAX, //
         },
+        logs::PmuLogBuffer,
         PteArray,
         GSP_PAGE_SHIFT,
         GSP_PAGE_SIZE, //
@@ -529,6 +531,7 @@ impl<'cmdq> Cmdq<'cmdq> {
     pub(crate) fn new(
         dev: &'cmdq device::Device<device::Bound>,
         bar: Bar0<'cmdq>,
+        pmu_log: Arc<PmuLogBuffer>,
     ) -> impl PinInit<Self, Error> + 'cmdq {
         pin_init_scope(move || {
             let gsp_mem = DmaGspMem::new(dev)?;
@@ -540,6 +543,7 @@ pub(crate) fn new(
                     bar,
                     gsp_mem,
                     seq: 0,
+                    pmu_log,
                 }),
             }))
         })
@@ -655,6 +659,8 @@ struct CmdqInner<'a> {
     seq: u32,
     /// Memory area shared with the GSP for communicating commands and messages.
     gsp_mem: DmaGspMem<'a>,
+    /// Buffer capturing PMU `UCODE_LIBOS_PRINT` events.
+    pmu_log: Arc<PmuLogBuffer>,
 }
 
 impl CmdqInner<'_> {
@@ -882,7 +888,7 @@ fn receive_msg<M: MessageFromGsp>(&mut self, timeout: Delta) -> Result<M>
                     }
                 })
         } else {
-            self.log_event(function, seq);
+            self.handle_event(function, seq, message.contents);
 
             Err(ENOMSG)
         };
@@ -926,12 +932,13 @@ fn await_msg<M: MessageFromGsp>(&mut self) -> Result<M>
         }
     }
 
-    /// Logs an event, meaning a message that no caller was waiting for.
+    /// Handles an event, meaning a message that no caller was waiting for.
     ///
-    /// An OS error or robust-channel record is logged at error level and an unknown function code
-    /// at warning level. Every other event is recorded only by the receive trace in
-    /// [`Self::wait_for_msg`].
-    fn log_event(&self, function: Result<MsgFunction, u32>, seq: u32) {
+    /// An OS error or robust-channel record is logged at error level, a PMU
+    /// `UCODE_LIBOS_PRINT` dump is captured into `logpmu`, and an unknown
+    /// function code is logged at warning level. Every other event is recorded
+    /// only by the receive trace in [`Self::wait_for_msg`].
+    fn handle_event(&self, function: Result<MsgFunction, u32>, seq: u32, contents: (&[u8], &[u8])) {
         match function {
             Ok(MsgFunction::OsErrorLog) => {
                 dev_err!(&self.dev, "GSP reported an OS error (seq {})\n", seq);
@@ -943,6 +950,31 @@ fn log_event(&self, function: Result<MsgFunction, u32>, seq: u32) {
                     seq
                 );
             }
+            Ok(MsgFunction::UcodeLibOsPrint) => match self.pmu_log.capture_event(contents) {
+                Ok(size) => {
+                    dev_dbg!(
+                        &self.dev,
+                        "captured PMU libos print buffer ({} bytes, seq {})\n",
+                        size,
+                        seq
+                    );
+                }
+                Err(ENOMSG) => {
+                    dev_dbg!(
+                        &self.dev,
+                        "ignoring non-PMU libos print event (seq {})\n",
+                        seq
+                    );
+                }
+                Err(e) => {
+                    dev_warn!(
+                        &self.dev,
+                        "failed to capture PMU libos print event (seq {}): {:?}\n",
+                        seq,
+                        e
+                    );
+                }
+            },
             // Nothing to do for the remaining known function codes.
             Ok(_) => {}
             Err(raw) => {
@@ -975,8 +1007,8 @@ fn drain(&mut self) -> Result {
             let function = msg.header.function();
             let seq = msg.header.sequence();
 
+            self.handle_event(function, seq, msg.contents);
             self.gsp_mem.advance_cpu_read_ptr(pages);
-            self.log_event(function, seq);
         }
 
         Ok(())
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index 918a7ae809eb..8ef96868ace0 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -636,6 +636,42 @@ unsafe impl FromBytes for RunCpuSequencer {}
 // SAFETY: Padding is explicit and will not contain uninitialized data.
 unsafe impl AsBytes for RunCpuSequencer {}
 
+/// Class ID identifying the PMU engine in [`UcodeLibOsPrintHeader`].
+const NV_GSP_MSG_EVENT_UCODE_LIBOS_CLASS_PMU: u32 = 0xf3d722;
+
+/// Header of a `UCODE_LIBOS_PRINT` GSP event payload.
+///
+/// The header is followed immediately by [`Self::buf_size`] bytes of raw LIBOS
+/// print buffer data.
+#[repr(transparent)]
+pub(crate) struct UcodeLibOsPrintHeader(bindings::rpc_ucode_libos_print_v1e_08);
+
+static_assert!(size_of::<UcodeLibOsPrintHeader>() == 8);
+
+impl UcodeLibOsPrintHeader {
+    /// Returns the engine class ID encoded in bits `[31:8]` of `ucode_eng_desc`.
+    pub(crate) const fn engine_class(&self) -> u32 {
+        self.0.ucode_eng_desc >> 8
+    }
+
+    /// Returns `true` if this print event originated from the PMU engine.
+    pub(crate) const fn is_pmu(&self) -> bool {
+        self.engine_class() == NV_GSP_MSG_EVENT_UCODE_LIBOS_CLASS_PMU
+    }
+
+    /// Returns the length in bytes of the print buffer following this header.
+    pub(crate) const fn buf_size(&self) -> usize {
+        num::u32_as_usize(self.0.libos_print_buf_size)
+    }
+}
+
+// SAFETY: This struct only contains integer fields and a zero-sized incomplete array marker,
+// so all bit patterns are valid.
+unsafe impl FromBytes for UcodeLibOsPrintHeader {}
+
+// SAFETY: All fields are packed without padding and do not contain uninitialized bytes.
+unsafe impl AsBytes for UcodeLibOsPrintHeader {}
+
 /// Struct containing the arguments required to pass a memory buffer to the GSP
 /// for use during initialisation.
 ///
diff --git a/drivers/gpu/nova-core/gsp/fw/r570_144/bindings.rs b/drivers/gpu/nova-core/gsp/fw/r570_144/bindings.rs
index afe3e007f088..9a9631e9cb3d 100644
--- a/drivers/gpu/nova-core/gsp/fw/r570_144/bindings.rs
+++ b/drivers/gpu/nova-core/gsp/fw/r570_144/bindings.rs
@@ -982,6 +982,13 @@ pub struct rpc_run_cpu_sequencer_v17_00 {
     pub regSaveArea: [u32_; 8usize],
     pub commandBuffer: __IncompleteArrayField<u32_>,
 }
+#[repr(C)]
+#[derive(Debug, Default, MaybeZeroable)]
+pub struct rpc_ucode_libos_print_v1e_08 {
+    pub ucode_eng_desc: u32_,
+    pub libos_print_buf_size: u32_,
+    pub libos_print_buf: __IncompleteArrayField<u8_>,
+}
 pub const GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_WRITE: GSP_SEQ_BUF_OPCODE = 0;
 pub const GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_MODIFY: GSP_SEQ_BUF_OPCODE = 1;
 pub const GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_POLL: GSP_SEQ_BUF_OPCODE = 2;
diff --git a/drivers/gpu/nova-core/gsp/logs.rs b/drivers/gpu/nova-core/gsp/logs.rs
new file mode 100644
index 000000000000..400508df2119
--- /dev/null
+++ b/drivers/gpu/nova-core/gsp/logs.rs
@@ -0,0 +1,450 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+//! GSP-RM LIBOS logging buffers and `debugfs` retention.
+//!
+//! GSP-RM emits encoded printf-like diagnostics into three DMA ring buffers
+//! (`loginit`, `logintr`, `logrm`) and sends PMU LIBOS print dumps over the
+//! message queue (`logpmu`). All four buffers are exposed through `debugfs`.
+//!
+//! When the `keep_gsp_logging` module parameter is enabled, any non-empty
+//! buffers are snapshotted into regular kernel memory when the [`Gsp`]
+//! instance is dropped (for example after a `probe()` failure or device
+//! unbind) and kept mounted in `debugfs` until the module unloads or the same
+//! device probes again.
+
+use kernel::{
+    debugfs::{
+        self,
+        BinaryWriter, //
+    },
+    device,
+    dma::Coherent,
+    fs::file,
+    io::{
+        io_project,
+        Io, //
+    },
+    new_mutex,
+    prelude::*,
+    str::CString,
+    sync::{
+        Arc,
+        Mutex, //
+    },
+    transmute::FromBytes,
+    uaccess::UserSliceWriter, //
+};
+
+use crate::{
+    gsp::{
+        fw::UcodeLibOsPrintHeader,
+        PteArray,
+        GSP_PAGE_SIZE, //
+    },
+    sbuffer::SBufferIter, //
+};
+
+/// Number of GSP pages to use in a RM log buffer.
+const RM_LOG_BUFFER_NUM_PAGES: usize = 0x10;
+
+/// Size in bytes of each DMA-backed GSP-RM log buffer.
+const LOG_BUFFER_SIZE: usize = RM_LOG_BUFFER_NUM_PAGES * GSP_PAGE_SIZE;
+
+/// Returns `true` if `put_ptr` indicates valid logged data in a buffer of `buffer_size` bytes.
+///
+/// Offset 0 of a LIBOS log buffer stores the `u64` put pointer (`pp`). Initially `pp == 0`.
+/// Once GSP-RM writes entries, `pp` points to the next `u64` slot in the buffer, so valid
+/// logging data satisfies `1 <= pp < buffer_size / size_of::<u64>()`.
+pub(crate) const fn log_put_pointer_is_valid(put_ptr: u64, buffer_size: usize) -> bool {
+    let max_entries = (buffer_size / size_of::<u64>()) as u64;
+    put_ptr >= 1 && put_ptr < max_entries
+}
+
+/// DMA-backed GSP-RM logging buffer.
+///
+/// The logging buffers are byte queues that contain encoded printf-like
+/// messages from GSP-RM. They need to be decoded by a special application
+/// that can parse the buffers.
+///
+/// The `loginit` buffer contains logs from early GSP-RM init and
+/// exception dumps. The `logrm` buffer contains the subsequent logs. Both are
+/// written to directly by GSP-RM and can be any multiple of [`GSP_PAGE_SIZE`].
+///
+/// The physical address map for the log buffer is stored in the buffer
+/// itself, starting with offset 1. Offset 0 contains the "put" pointer (`pp`).
+/// Initially, `pp` is equal to 0. If the buffer has valid logging data in it,
+/// then `pp` points to the index into the buffer where the next logging entry
+/// will be written. Therefore, the logging data is valid if:
+/// `1 <= pp < sizeof(buffer) / sizeof(u64)`.
+pub(super) struct LogBuffer<'a>(Coherent<'a, [u8; LOG_BUFFER_SIZE]>);
+
+impl<'a> LogBuffer<'a> {
+    /// Creates a new [`LogBuffer`] mapped on `dev`.
+    pub(super) fn new(dev: &'a device::Device<device::Bound>) -> Result<Self> {
+        let obj = Self(Coherent::zeroed(dev, GFP_KERNEL)?);
+
+        let start_addr = obj.0.dma_address();
+
+        let pte_view = io_project!(
+            obj.0,
+            [build: size_of::<u64>()..][build: ..RM_LOG_BUFFER_NUM_PAGES * size_of::<u64>()]
+        )
+        .try_cast::<PteArray<RM_LOG_BUFFER_NUM_PAGES>>()?;
+        PteArray::init(pte_view, start_addr)?;
+
+        Ok(obj)
+    }
+
+    /// Returns the underlying coherent DMA allocation for LIBOS init arguments.
+    pub(super) fn dma_coherent(&self) -> &Coherent<'a, [u8; LOG_BUFFER_SIZE]> {
+        &self.0
+    }
+
+    /// Reads the put pointer stored at offset 0 of the buffer.
+    fn put_pointer(&self) -> u64 {
+        let mut bytes = [0u8; size_of::<u64>()];
+        io_project!(self.0, [build: ..size_of::<u64>()]).copy_to_slice(&mut bytes);
+        u64::from_le_bytes(bytes)
+    }
+
+    /// Copies the buffer into regular kernel memory if it contains valid logged data.
+    fn snapshot(&self) -> Result<Option<KVVec<u8>>> {
+        if !log_put_pointer_is_valid(self.put_pointer(), LOG_BUFFER_SIZE) {
+            return Ok(None);
+        }
+
+        let mut copy = KVVec::zeroed(LOG_BUFFER_SIZE, GFP_KERNEL)?;
+        io_project!(self.0, [build: ..]).copy_to_slice(copy.as_mut_slice());
+        Ok(Some(copy))
+    }
+}
+
+/// Inner state of [`PmuLogBuffer`], protected by a [`Mutex`].
+struct PmuLogBufferInner {
+    data: KVVec<u8>,
+    has_data: bool,
+}
+
+/// Kernel-memory buffer storing the latest PMU `UCODE_LIBOS_PRINT` dump.
+///
+/// Unlike `loginit`, `logintr`, and `logrm`, the PMU print buffer is delivered
+/// via an asynchronous `UCODE_LIBOS_PRINT` GSP RPC event rather than DMA and
+/// is always at most [`GSP_PAGE_SIZE`] bytes.
+#[pin_data]
+pub(crate) struct PmuLogBuffer {
+    #[pin]
+    inner: Mutex<PmuLogBufferInner>,
+}
+
+impl PmuLogBuffer {
+    /// Creates an in-place initializer for a zeroed [`PmuLogBuffer`].
+    pub(crate) fn new() -> impl PinInit<Self, Error> {
+        pin_init::pin_init_scope(|| {
+            let data = KVVec::zeroed(GSP_PAGE_SIZE, GFP_KERNEL)?;
+            Ok(try_pin_init!(Self {
+                inner <- new_mutex!(PmuLogBufferInner {
+                    data,
+                    has_data: false,
+                }),
+            }))
+        })
+    }
+
+    /// Parses a `UCODE_LIBOS_PRINT` event payload and stores it if it comes from the PMU.
+    ///
+    /// # Errors
+    ///
+    /// - `EINVAL` if the header or payload is truncated.
+    /// - `ENOMSG` if the event belongs to an engine class other than PMU.
+    /// - `E2BIG` if the advertised buffer exceeds [`GSP_PAGE_SIZE`].
+    pub(crate) fn capture_event(&self, contents: (&[u8], &[u8])) -> Result<usize> {
+        let total_len = contents.0.len().saturating_add(contents.1.len());
+        let header_len = size_of::<UcodeLibOsPrintHeader>();
+        if total_len < header_len {
+            return Err(EINVAL);
+        }
+
+        let mut sbuf = SBufferIter::new_reader([contents.0, contents.1]);
+        let mut hdr_bytes = [0u8; size_of::<UcodeLibOsPrintHeader>()];
+        sbuf.read_exact(&mut hdr_bytes)?;
+
+        let hdr = UcodeLibOsPrintHeader::from_bytes_copy(&hdr_bytes).ok_or(EIO)?;
+        if !hdr.is_pmu() {
+            return Err(ENOMSG);
+        }
+
+        let buf_size = hdr.buf_size();
+        if buf_size > GSP_PAGE_SIZE {
+            return Err(E2BIG);
+        }
+
+        if buf_size > total_len - header_len {
+            return Err(EINVAL);
+        }
+
+        let mut guard = self.inner.lock();
+        if buf_size > 0 {
+            sbuf.read_exact(&mut guard.data[..buf_size])?;
+            guard.data[buf_size..].fill(0);
+            guard.has_data = true;
+        } else {
+            guard.data.fill(0);
+            guard.has_data = false;
+        }
+
+        Ok(buf_size)
+    }
+
+    /// Copies the PMU log buffer if a non-empty dump has been captured.
+    fn snapshot(&self) -> Result<Option<KVVec<u8>>> {
+        let guard = self.inner.lock();
+        if !guard.has_data {
+            return Ok(None);
+        }
+
+        let mut copy = KVVec::with_capacity(guard.data.len(), GFP_KERNEL)?;
+        copy.extend_from_slice(guard.data.as_slice(), GFP_KERNEL)?;
+        Ok(Some(copy))
+    }
+}
+
+impl BinaryWriter for PmuLogBuffer {
+    fn write_to_slice(
+        &self,
+        writer: &mut UserSliceWriter,
+        offset: &mut file::Offset,
+    ) -> Result<usize> {
+        let guard = self.inner.lock();
+        guard.data.write_to_slice(writer, offset)
+    }
+}
+
+/// Snapshot of non-empty GSP-RM log buffers retained in `debugfs` after device teardown.
+pub(crate) struct RetainedLogs {
+    loginit: Option<KVVec<u8>>,
+    logintr: Option<KVVec<u8>>,
+    logrm: Option<KVVec<u8>>,
+    logpmu: Option<KVVec<u8>>,
+}
+
+impl RetainedLogs {
+    /// Returns `true` if none of the buffers contain logged data.
+    fn is_empty(&self) -> bool {
+        self.loginit.is_none()
+            && self.logintr.is_none()
+            && self.logrm.is_none()
+            && self.logpmu.is_none()
+    }
+
+    /// Populates `dir` with read-only binary files for each retained buffer.
+    fn populate_debugfs<'data>(&'data self, dir: &debugfs::ScopedDir<'data, '_>) {
+        if let Some(buf) = &self.loginit {
+            dir.read_binary_file(c"loginit", buf);
+        }
+        if let Some(buf) = &self.logintr {
+            dir.read_binary_file(c"logintr", buf);
+        }
+        if let Some(buf) = &self.logrm {
+            dir.read_binary_file(c"logrm", buf);
+        }
+        if let Some(buf) = &self.logpmu {
+            dir.read_binary_file(c"logpmu", buf);
+        }
+    }
+}
+
+/// Retained `debugfs` directory entry owned at module scope for a single PCI device.
+pub(crate) struct RetainedLogEntry {
+    dev_name: CString,
+    _scope: Pin<KBox<debugfs::Scope<RetainedLogs>>>,
+}
+
+impl RetainedLogEntry {
+    /// Creates a retained `debugfs` scope under `parent` named `dev_name`.
+    pub(crate) fn new(parent: &debugfs::Dir, dev_name: &CStr, logs: RetainedLogs) -> Result<Self> {
+        let owned_name = CString::try_from(dev_name)?;
+        let scope = KBox::pin_init(
+            parent.scope(logs, &owned_name, |retained, dir| {
+                retained.populate_debugfs(dir);
+            }),
+            GFP_KERNEL,
+        )?;
+
+        Ok(Self {
+            dev_name: owned_name,
+            _scope: scope,
+        })
+    }
+
+    /// Returns the device name identifying this retained `debugfs` directory.
+    pub(crate) fn dev_name(&self) -> &CStr {
+        &self.dev_name
+    }
+}
+
+/// Live GSP-RM log buffers exposed via `debugfs` while the device is bound.
+///
+/// Because [`debugfs::Scope`] drops its `debugfs` directory entry before dropping
+/// its inner data, [`Drop::drop`] on `LogBuffers` runs only after the live
+/// `debugfs` directory has been removed and no readers remain. When
+/// `keep_gsp_logging` is set, `drop` safely snapshots the buffers into regular
+/// kernel memory and re-exposes them under the module-level `debugfs` root.
+pub(super) struct LogBuffers<'a> {
+    dev: &'a device::Device<device::Bound>,
+    /// Init log buffer.
+    pub(super) loginit: LogBuffer<'a>,
+    /// Interrupts log buffer.
+    pub(super) logintr: LogBuffer<'a>,
+    /// RM log buffer.
+    pub(super) logrm: LogBuffer<'a>,
+    /// PMU log buffer populated from `UCODE_LIBOS_PRINT` events.
+    pub(super) logpmu: Arc<PmuLogBuffer>,
+}
+
+impl<'a> LogBuffers<'a> {
+    /// Creates a new [`LogBuffers`] collection for `dev`.
+    pub(super) fn new(
+        dev: &'a device::Device<device::Bound>,
+        loginit: LogBuffer<'a>,
+        logintr: LogBuffer<'a>,
+        logrm: LogBuffer<'a>,
+        logpmu: Arc<PmuLogBuffer>,
+    ) -> Self {
+        Self {
+            dev,
+            loginit,
+            logintr,
+            logrm,
+            logpmu,
+        }
+    }
+
+    /// Snapshots all non-empty log buffers into regular kernel memory.
+    fn snapshot(&self) -> Result<RetainedLogs> {
+        Ok(RetainedLogs {
+            loginit: self.loginit.snapshot()?,
+            logintr: self.logintr.snapshot()?,
+            logrm: self.logrm.snapshot()?,
+            logpmu: self.logpmu.snapshot()?,
+        })
+    }
+}
+
+impl Drop for LogBuffers<'_> {
+    fn drop(&mut self) {
+        if !cfg!(CONFIG_DEBUG_FS) || !crate::keep_gsp_logging() {
+            return;
+        }
+
+        let retained = match self.snapshot() {
+            Ok(retained) => retained,
+            Err(e) => {
+                dev_warn!(
+                    self.dev,
+                    "Failed to snapshot GSP logging buffers: {:?}\n",
+                    e
+                );
+                return;
+            }
+        };
+
+        if retained.is_empty() {
+            dev_dbg!(
+                self.dev,
+                "GSP logging buffers are empty; nothing to retain\n"
+            );
+            return;
+        }
+
+        match crate::store_retained_logs(self.dev.name(), retained) {
+            Ok(()) => dev_info!(self.dev, "Retained GSP logging buffers in debugfs\n"),
+            Err(e) => dev_warn!(
+                self.dev,
+                "Failed to retain GSP logging buffers in debugfs: {:?}\n",
+                e
+            ),
+        }
+    }
+}
+
+#[kunit_tests(nova_core_gsp_logs)]
+mod tests {
+    use super::*;
+
+    const PMU_ENG_DESC: u32 = 0xf3d722 << 8;
+
+    fn make_event(eng_desc: u32, advertised_size: u32, payload: &[u8]) -> Result<KVec<u8>> {
+        let mut msg = KVec::with_capacity(8 + payload.len(), GFP_KERNEL)?;
+        msg.extend_from_slice(&eng_desc.to_le_bytes(), GFP_KERNEL)?;
+        msg.extend_from_slice(&advertised_size.to_le_bytes(), GFP_KERNEL)?;
+        msg.extend_from_slice(payload, GFP_KERNEL)?;
+        Ok(msg)
+    }
+
+    #[test]
+    fn put_pointer_bounds() {
+        let max_entries = (LOG_BUFFER_SIZE / size_of::<u64>()) as u64;
+        assert!(!log_put_pointer_is_valid(0, LOG_BUFFER_SIZE));
+        assert!(log_put_pointer_is_valid(1, LOG_BUFFER_SIZE));
+        assert!(log_put_pointer_is_valid(max_entries - 1, LOG_BUFFER_SIZE));
+        assert!(!log_put_pointer_is_valid(max_entries, LOG_BUFFER_SIZE));
+        assert!(!log_put_pointer_is_valid(u64::MAX, LOG_BUFFER_SIZE));
+    }
+
+    #[test]
+    fn pmu_log_capture_and_overwrite() -> Result {
+        let pmu = Arc::pin_init(PmuLogBuffer::new(), GFP_KERNEL)?;
+        assert!(pmu.snapshot()?.is_none());
+
+        // Split header and payload across two ring slices to simulate wraparound.
+        let payload = b"PMU LIBOS TEST LOG";
+        let raw = make_event(PMU_ENG_DESC, payload.len() as u32, payload)?;
+        let (part1, part2) = raw.as_slice().split_at(5);
+        assert_eq!(pmu.capture_event((part1, part2))?, payload.len());
+
+        let snap = pmu.snapshot()?.ok_or(EIO)?;
+        assert_eq!(snap.len(), GSP_PAGE_SIZE);
+        assert_eq!(&snap[..payload.len()], payload);
+        assert!(snap[payload.len()..].iter().all(|&b| b == 0));
+
+        // A shorter subsequent event must zero-pad the remainder.
+        let shorter = b"OK";
+        let raw2 = make_event(PMU_ENG_DESC, shorter.len() as u32, shorter)?;
+        assert_eq!(pmu.capture_event((raw2.as_slice(), &[]))?, shorter.len());
+
+        let snap2 = pmu.snapshot()?.ok_or(EIO)?;
+        assert_eq!(&snap2[..shorter.len()], shorter);
+        assert!(snap2[shorter.len()..].iter().all(|&b| b == 0));
+
+        Ok(())
+    }
+
+    #[test]
+    fn pmu_log_rejects_invalid_events_without_clobbering() -> Result {
+        let pmu = Arc::pin_init(PmuLogBuffer::new(), GFP_KERNEL)?;
+        let valid = b"KEEP";
+        let raw = make_event(PMU_ENG_DESC, valid.len() as u32, valid)?;
+        pmu.capture_event((raw.as_slice(), &[]))?;
+
+        // Truncated header.
+        assert_eq!(pmu.capture_event((&[0u8; 4], &[])), Err(EINVAL));
+
+        // Unknown engine class.
+        let bad_class = make_event(0x123456 << 8, 4, b"ABCD")?;
+        assert_eq!(pmu.capture_event((bad_class.as_slice(), &[])), Err(ENOMSG));
+
+        // Oversized buffer (> GSP_PAGE_SIZE).
+        let too_big = make_event(PMU_ENG_DESC, (GSP_PAGE_SIZE + 1) as u32, &[])?;
+        assert_eq!(pmu.capture_event((too_big.as_slice(), &[])), Err(E2BIG));
+
+        // Truncated payload (advertised 16 bytes, only 4 present).
+        let truncated = make_event(PMU_ENG_DESC, 16, b"ABCD")?;
+        assert_eq!(pmu.capture_event((truncated.as_slice(), &[])), Err(EINVAL));
+
+        // Existing valid contents must remain intact after rejected events.
+        let snap = pmu.snapshot()?.ok_or(EIO)?;
+        assert_eq!(&snap[..valid.len()], valid);
+
+        Ok(())
+    }
+}
diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-core/nova_core.rs
index a8f6dc22057b..f182ebb6b928 100644
--- a/drivers/gpu/nova-core/nova_core.rs
+++ b/drivers/gpu/nova-core/nova_core.rs
@@ -35,11 +35,53 @@
 // TODO: Move this into per-module data once that exists.
 static mut DEBUGFS_ROOT: Option<debugfs::Dir> = None;
 
-/// Guard that clears `DEBUGFS_ROOT` when dropped.
+kernel::sync::global_lock! {
+    // SAFETY: Initialized once in `NovaCoreModule::init` before driver registration
+    // and cleared in `DebugfsRootGuard::drop` after driver unregistration.
+    unsafe(uninit) static RETAINED_LOGS: Mutex<KVec<gsp::logs::RetainedLogEntry>> = KVec::new();
+}
+
+/// Returns whether GSP-RM `debugfs` log buffers should be retained after teardown.
+pub(crate) fn keep_gsp_logging() -> bool {
+    module_parameters::keep_gsp_logging.value()
+}
+
+/// Returns the module-wide `debugfs` root directory (`nova-core`).
+pub(crate) fn debugfs_root() -> &'static debugfs::Dir {
+    #[allow(static_mut_refs)]
+    // SAFETY: `DEBUGFS_ROOT` is initialized before driver registration and cleared
+    // only after driver unregistration, so no device code can race with its mutation.
+    //
+    // PANIC: `DEBUGFS_ROOT` is always `Some` while the PCI driver is registered.
+    unsafe { DEBUGFS_ROOT.as_ref() }.expect("DEBUGFS_ROOT not initialized")
+}
+
+/// Removes any retained `debugfs` log directory previously stored for `dev_name`.
+pub(crate) fn clear_retained_logs_for(dev_name: &CStr) {
+    let mut retained = RETAINED_LOGS.lock();
+    retained.retain(|entry| entry.dev_name() != dev_name);
+}
+
+/// Publishes a retained snapshot of GSP log buffers in `debugfs` until module unload.
+pub(crate) fn store_retained_logs(dev_name: &CStr, logs: gsp::logs::RetainedLogs) -> Result {
+    let mut retained = RETAINED_LOGS.lock();
+    retained.retain(|entry| entry.dev_name() != dev_name);
+
+    let entry = gsp::logs::RetainedLogEntry::new(debugfs_root(), dev_name, logs)?;
+    retained.push(entry, GFP_KERNEL)?;
+
+    Ok(())
+}
+
+/// Guard that clears retained logs and `DEBUGFS_ROOT` when dropped.
 struct DebugfsRootGuard;
 
 impl Drop for DebugfsRootGuard {
     fn drop(&mut self) {
+        // Drop retained `debugfs` scopes and free the `KVec` backing allocation
+        // before removing `DEBUGFS_ROOT`.
+        *RETAINED_LOGS.lock() = KVec::new();
+
         // SAFETY: This guard is dropped after `_driver` (due to field order),
         // so the driver is unregistered and no probe() can be running.
         unsafe { DEBUGFS_ROOT = None };
@@ -49,7 +91,7 @@ fn drop(&mut self) {
 #[pin_data]
 struct NovaCoreModule {
     // Fields are dropped in declaration order, so `_driver` is dropped first,
-    // then `_debugfs_guard` clears `DEBUGFS_ROOT`.
+    // then `_debugfs_guard` clears retained logs and `DEBUGFS_ROOT`.
     #[pin]
     _driver: Registration<pci::Adapter<driver::NovaCoreDriver>>,
     _debugfs_guard: DebugfsRootGuard,
@@ -59,6 +101,10 @@ impl InPlaceModule for NovaCoreModule {
     fn init(module: &'static kernel::ThisModule) -> impl PinInit<Self, Error> {
         let dir = debugfs::Dir::new(c"nova-core");
 
+        // SAFETY: We are the only driver code running during init, so `RETAINED_LOGS`
+        // is initialized exactly once before any driver callback can access it.
+        unsafe { RETAINED_LOGS.init() };
+
         // SAFETY: We are the only driver code running during init, so there
         // cannot be any concurrent access to `DEBUGFS_ROOT`.
         unsafe { DEBUGFS_ROOT = Some(dir) };
@@ -77,6 +123,12 @@ fn init(module: &'static kernel::ThisModule) -> impl PinInit<Self, Error> {
     description: "Nova Core GPU driver",
     license: "GPL v2",
     firmware: [],
+    params: {
+        keep_gsp_logging: bool {
+            default: false,
+            description: "Retain GSP-RM debugfs log buffers after probe failure or unbind",
+        },
+    },
 }
 
 kernel::module_firmware!(firmware::ModInfoBuilder);
diff --git a/drivers/gpu/nova-core/sbuffer.rs b/drivers/gpu/nova-core/sbuffer.rs
index 3a41d224c77a..b8c01104c255 100644
--- a/drivers/gpu/nova-core/sbuffer.rs
+++ b/drivers/gpu/nova-core/sbuffer.rs
@@ -146,7 +146,6 @@ fn get_slice(&mut self, len: usize) -> Option<&'a [u8]> {
 
     /// Ideally we would implement `Read`, but it is not available in `core`.
     /// So mimic `std::io::Read::read_exact`.
-    #[expect(unused)]
     pub(crate) fn read_exact(&mut self, mut dst: &mut [u8]) -> Result {
         while !dst.is_empty() {
             match self.get_slice(dst.len()) {

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.56.1

