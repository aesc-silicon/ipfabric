// SPDX-FileCopyrightText: 2026 aesc silicon
//
// SPDX-License-Identifier: CERN-OHL-W-2.0

val spinalVersion = "1.13.0"

ThisBuild / organization := "com.aesc-silicon"
ThisBuild / scalaVersion := "2.12.18"
ThisBuild / version      := "1.0.0"

libraryDependencySchemes += "org.scala-lang.modules" %% "scala-xml" % VersionScheme.Always

lazy val root = (project in file("."))
  .settings(
    name := "ipfabric",
    libraryDependencies ++= Seq(
      "com.github.spinalhdl" % "spinalhdl-core_2.12" % spinalVersion,
      "com.github.spinalhdl" % "spinalhdl-lib_2.12" % spinalVersion,
      compilerPlugin("com.github.spinalhdl" % "spinalhdl-idsl-plugin_2.12" % spinalVersion),
      "org.scalatest" %% "scalatest" % "3.2.5",
      "org.yaml" % "snakeyaml" % "1.8",
    ),
    Compile / scalaSource := baseDirectory.value / "exports",
    run / connectInput := true,
    fork := true,
  )
  .dependsOn(nafarr, zibal)

lazy val nafarr = RootProject(file("modules/elements/nafarr/"))
lazy val zibal  = RootProject(file("modules/elements/zibal/"))
