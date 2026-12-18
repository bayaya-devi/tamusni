-- Priority, complete English translations for the three new explainers.
INSERT INTO content_translations(content_id,locale,title,excerpt,body,summary,ai_disclosure,created_at,updated_at) VALUES
('editorial-nist-deepfake-2026','en','Deepfakes: why NIST wants to measure detection tools first','NIST is launching a consultation and evaluation resources for forensic laboratories. The aim is not to promise an infallible detector, but to build comparable, verifiable methods.','## A question of evidence, not merely of images

Synthetic images, voices and videos are becoming more convincing, yet no single technique can systematically separate them from authentic material. For forensic laboratories, the challenge is therefore not only to spot an artefact. They must be able to explain how a tool was evaluated, under which conditions it works and where its limits lie.

## What NIST is starting

On 17 December 2026, the National Institute of Standards and Technology announced an initiative to gather methods used by examiners and prepare an evaluation framework. The agency is asking practitioners for information and releasing educational material to help laboratories validate their own tools and procedures.

## Evaluation instead of declarations

The project is intended to lead to a set of tests and guidelines. This matters because a detection model can perform well on known material and fail on a new generation technique, a compressed video or a degraded recording. A useful evaluation must therefore state its datasets, metrics and test scenarios.

## A voluntary but practical framework

The initiative sits within NIST work on advanced-system risk management. These documents do not replace forensic expertise or the procedural rules that apply in each jurisdiction. They can, however, help organisations compare tool performance before using it on evidentiary material.

## What the public can take from it

Deepfake detection will not be solved by a universal button. NIST is emphasising method: document tests, understand error rates and retain qualified human review when the stakes are high.','NIST is preparing an evaluation framework for deepfake-detection tools so that laboratories can measure both performance and limitations.','Prepared with AI assistance; sources are listed below.',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now')),
('editorial-imap-heliosphere-2026','en','IMAP: early maps of the Solar System’s edge reveal a more dynamic boundary','The first six months of IMAP data provide new clues about the heliosphere, the vast bubble formed by the solar wind around the Solar System.','## Mapping an invisible boundary

The heliosphere is the region dominated by the Sun’s solar wind and magnetic field. It forms a vast bubble around the Solar System and interacts with the interstellar medium. Its shape cannot be photographed directly like a planet: scientists infer it from energetic particles and fields measured at a distance.

## IMAP’s first results

NASA says that IMAP’s first six months of observations revealed new structures at the edge of this region. One feature, called a filament, suggests that the heliosphere’s boundary is not a smooth, motionless shell. The data also refine knowledge of the heliosphere’s tail and nearby interstellar magnetic fields.

## Why mapping matters

The heliosphere helps modulate part of the energetic-particle environment coming from interstellar space. Understanding its shape and variations helps describe the environment travelled through by distant spacecraft, as well as the Sun’s immediate galactic neighbourhood. The subject belongs as much to plasma physics as it does to astronomy.

## A mission built to accumulate data

Launched in 2025, IMAP observes from the L1 Lagrange point between Earth and the Sun. These first maps are the beginning of the mission, not a definitive description. The detected structures must be followed over time and compared with physical models to distinguish lasting effects from temporary variations.

## Science that needs patience

IMAP’s value lies less in a spectacular image than in the continuity of its measurements. Each new observing period can refine the geometry of the heliosphere and the conditions of the local interstellar medium.','IMAP’s first data suggest that the heliosphere has complex, evolving structures whose interpretation will require continued observation.','Prepared with AI assistance; sources are listed below.',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now')),
('editorial-esa-casas-2026','en','ESA: what the CASAS project is testing before anyone can speak of AI satellite swarms','ESA has opened an initial research phase to optimise routing in future space networks. It is a demonstrator and a technology roadmap, not an operational swarm.','## A network problem before an artificial-intelligence problem

Future satellite networks will have to route data among platforms, terminals and ground stations under changing conditions. When a link is unavailable or a workload rises, the network must choose another path without losing security and timing constraints. That coordination problem is what the European Space Agency’s CASAS project intends to explore.

## An initial phase, not a deployed constellation

ESA is working with the German company NeuralAgent on the first phase of the Cognitive Artificial Intelligence-Swarm Satellites programme. The stated aim is to produce a space digital twin able to demonstrate signal-routing optimisation in possible future European optical-space communication networks.

## What a digital twin means here

The demonstrator is meant to reproduce, in simulation, the behaviour of platforms, terminals and distributed processors. It makes it possible to test routing rules and computing loads before putting them on real systems. Simulation results are not yet validation in orbit, but they can reduce architecture risks.

## Promises that need boundaries

The expression satellite swarm suggests general autonomy. ESA’s announcement, however, describes a gradual roadmap: coordination of independently developed systems, shared computing and technology demonstrations. Cybersecurity, ground control, compatibility among operators and resilience remain decisive questions.

## Why this project is worth following

Space communications are becoming critical infrastructure for observation, navigation and connectivity services. CASAS is interesting because it treats AI as a way to optimise a distributed system, rather than as an abstract promise of autonomy.','CASAS is an ESA research phase on routing and distributed computing in future space networks; no autonomous constellation has been announced as operational.','Prepared with AI assistance; sources are listed below.',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'));

UPDATE content_translation_status SET status='ready',error_code=NULL,updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE locale='en' AND content_id IN ('editorial-nist-deepfake-2026','editorial-imap-heliosphere-2026','editorial-esa-casas-2026');
