import '../models/issue_model.dart';

List<IssueModel> getIssuesData() {
  return [
    IssueModel(
      id: '1',
      title: 'POOR SOIL COMPACTION',
      stage: IssueStage.sitePreparation,
      priority: IssuePriority.high,
      description:
          'Insufficient soil compaction before construction, leading to uneven load distribution and potential structural settlement.',
      whatWentWrong:
          'The soil was not compacted to the required density before further construction works began.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Rushed site preparation',
        'Inadequate compaction equipment',
        'Lack of density control and testing',
      ],
      consequences: '',
      consequencesPoints: [
        'Uneven foundation settlement',
        'Cracks in foundations and walls',
        'Long-term structural instability',
      ],
      howItShouldBeDone:
          'Soil must be compacted in layers to the specified density, with proper moisture control and verification tests.',
      howToFix: '',
      howToFixPoints: [
        'Re-compact accessible areas to required density',
        'Stabilize soil using additional material if needed',
        'Monitor settlement if full correction is not possible',
      ],
      costImpact:
          'High — correction is complex and often requires significant additional work.',
      proTips:
          'Always verify soil compaction with on-site testing before starting foundation works.',
    ),
    IssueModel(
      id: '2',
      title: 'INCORRECT SITE LEVELING',
      stage: IssueStage.sitePreparation,
      priority: IssuePriority.medium,
      description:
          'Improper leveling of the construction site, resulting in uneven load distribution and drainage issues.',
      whatWentWrong:
          'The site surface was not leveled correctly before construction works began.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Insufficient site surveying',
        'Inaccurate equipment or setup',
        'Lack of supervision during leveling',
      ],
      consequences: '',
      consequencesPoints: [
        'Uneven foundation loads',
        'Drainage and water runoff issues',
        'Additional correction work during construction',
      ],
      howItShouldBeDone:
          'The site must be leveled according to design elevations using accurate surveying and controlled equipment.',
      howToFix: '',
      howToFixPoints: [
        'Re-level affected areas to design marks',
        'Improve surface drainage where required',
        'Verify elevations before continuing construction',
      ],
      costImpact:
          'Medium — corrections are manageable but may affect schedule and budget.',
      proTips:
          'Always verify site levels using survey instruments before foundation works.',
    ),
    IssueModel(
      id: '3',
      title: 'INCORRECT FOUNDATION DEPTH',
      stage: IssueStage.foundation,
      priority: IssuePriority.high,
      description:
          'Foundation depth does not meet design or soil requirements, increasing the risk of frost heave and structural instability.',
      whatWentWrong:
          'The foundation was installed at an incorrect depth that does not comply with design specifications or soil conditions.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Incorrect or missing soil analysis',
        'Misinterpretation of design drawings',
        'Cost reduction by reducing excavation depth',
      ],
      consequences: '',
      consequencesPoints: [
        'Frost heave and seasonal movement',
        'Uneven foundation settlement',
        'Cracks in structural elements',
      ],
      howItShouldBeDone:
          'Foundation depth must be determined based on soil conditions, frost depth, and structural design requirements.',
      howToFix: '',
      howToFixPoints: [
        'Lower foundation to the required depth where possible',
        'Add insulation or frost protection measures',
        'Monitor foundation movement if full correction is not feasible',
      ],
      costImpact:
          'High — correction is technically complex and often requires significant additional work.',
      proTips:
          'Never adjust foundation depth without verifying soil and frost depth requirements.',
    ),
    IssueModel(
      id: '4',
      title: 'POOR FORMWORK ALIGNMENT',
      stage: IssueStage.foundation,
      priority: IssuePriority.medium,
      description:
          'Incorrect alignment of formwork, resulting in dimensional inaccuracies and uneven concrete surfaces.',
      whatWentWrong:
          'Formwork was installed out of alignment and did not match the required geometry or levels.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Inaccurate setup of formwork panels',
        'Lack of level and plumb checks',
        'Rushed installation before concrete placement',
      ],
      consequences: '',
      consequencesPoints: [
        'Uneven or slanted concrete elements',
        'Increased need for corrective works',
        'Difficulties during subsequent construction stages',
      ],
      howItShouldBeDone:
          'Formwork must be accurately aligned and secured, with levels and dimensions verified before concrete placement.',
      howToFix: '',
      howToFixPoints: [
        'Correct alignment before concrete placement if detected early',
        'Grind or repair surface irregularities after stripping',
        'Adjust subsequent elements to compensate where possible',
      ],
      costImpact:
          'Medium — usually correctable, but may affect quality and schedule.',
      proTips:
          'Always perform final alignment checks immediately before pouring concrete.',
    ),
    IssueModel(
      id: '5',
      title: 'MISSING STRUCTURAL CONNECTIONS',
      stage: IssueStage.structure,
      priority: IssuePriority.high,
      description:
          'Required structural connections between elements are missing, compromising the integrity of the load-bearing system.',
      whatWentWrong:
          'Structural elements were not properly connected as specified in the design documentation.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Omission during construction works',
        'Misunderstanding of connection details',
        'Poor coordination between trades',
      ],
      consequences: '',
      consequencesPoints: [
        'Loss of structural continuity',
        'Increased risk of movement and deformation',
        'Potential structural failure under load',
      ],
      howItShouldBeDone:
          'All structural connections must be installed according to design details to ensure proper load transfer and stability.',
      howToFix: '',
      howToFixPoints: [
        'Install missing connectors or fasteners where accessible',
        'Strengthen joints using approved reinforcement methods',
        'Conduct structural assessment if full correction is not possible',
      ],
      costImpact:
          'High — repairs often require partial dismantling or reinforcement.',
      proTips:
          'Always verify structural connections before covering or enclosing elements.',
    ),
    IssueModel(
      id: '6',
      title: 'OVERLOADED FLOOR SLABS',
      stage: IssueStage.structure,
      priority: IssuePriority.high,
      description:
          'Floor slabs are subjected to loads exceeding their design capacity, increasing the risk of deformation or failure.',
      whatWentWrong:
          'Floor slabs were loaded beyond the limits defined in the structural design.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Change of building use without structural review',
        'Additional equipment or storage loads',
        'Misunderstanding of load-bearing limits',
      ],
      consequences: '',
      consequencesPoints: [
        'Excessive deflection or cracking',
        'Long-term structural damage',
        'Risk of sudden structural failure',
      ],
      howItShouldBeDone:
          'Floor slabs must only carry loads defined in the structural design, with any changes reviewed by an engineer.',
      howToFix: '',
      howToFixPoints: [
        'Reduce applied loads immediately',
        'Strengthen slabs using reinforcement or supports',
        'Perform structural assessment to confirm safety',
      ],
      costImpact:
          'High — strengthening measures can be complex and costly.',
      proTips:
          'Never increase floor loads without verifying slab capacity with a structural engineer.',
    ),
    IssueModel(
      id: '7',
      title: 'STRUCTURAL CRACKS IGNORED',
      stage: IssueStage.structure,
      priority: IssuePriority.medium,
      description:
          'Visible structural cracks are left unaddressed, allowing underlying issues to worsen over time.',
      whatWentWrong:
          'Existing cracks in structural elements were not investigated or repaired.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Assuming cracks are cosmetic',
        'Lack of structural assessment',
        'Delaying repairs to reduce costs',
      ],
      consequences: '',
      consequencesPoints: [
        'Progressive crack widening',
        'Reduced structural durability',
        'Hidden structural damage over time',
      ],
      howItShouldBeDone:
          'All structural cracks must be assessed to determine their cause and severity before deciding on corrective measures.',
      howToFix: '',
      howToFixPoints: [
        'Inspect cracks to identify structural significance',
        'Repair cracks using appropriate methods',
        'Monitor crack development if immediate repair is not required',
      ],
      costImpact:
          'Medium — early intervention is usually manageable, delays increase repair complexity.',
      proTips:
          'Treat every structural crack as a potential indicator of deeper issues.',
    ),
    IssueModel(
      id: '8',
      title: 'NO GROUNDING SYSTEM',
      stage: IssueStage.engineeringSystems,
      priority: IssuePriority.high,
      description:
          'Absence of a grounding system, creating serious electrical safety risks for people and equipment.',
      whatWentWrong:
          'Electrical grounding was not installed or was completely omitted during system installation.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Lack of electrical design oversight',
        'Cost-cutting during installation',
        'Misunderstanding of safety requirements',
      ],
      consequences: '',
      consequencesPoints: [
        'High risk of electric shock',
        'Damage to electrical equipment',
        'Increased fire hazard',
      ],
      howItShouldBeDone:
          'All electrical systems must include a properly designed and installed grounding system in accordance with safety standards.',
      howToFix: '',
      howToFixPoints: [
        'Install a compliant grounding system',
        'Connect all required electrical components to ground',
        'Perform electrical safety testing after installation',
      ],
      costImpact:
          'High — safety-critical correction requiring professional electrical work.',
      proTips:
          'Never operate electrical systems without a verified grounding installation.',
    ),
    IssueModel(
      id: '9',
      title: 'POOR ACCESS TO SERVICE SYSTEMS',
      stage: IssueStage.engineeringSystems,
      priority: IssuePriority.low,
      description:
          'Service systems are installed without adequate access for inspection, maintenance, or repair.',
      whatWentWrong:
          'Engineering systems were installed in locations that are difficult or impossible to access after completion.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Poor coordination between design and installation',
        'Focus on aesthetics over maintainability',
        'Lack of maintenance planning',
      ],
      consequences: '',
      consequencesPoints: [
        'Difficult or impossible maintenance',
        'Increased repair time and costs',
        'Potential system damage during access works',
      ],
      howItShouldBeDone:
          'All service systems must be designed and installed with sufficient access for inspection and maintenance.',
      howToFix: '',
      howToFixPoints: [
        'Create access panels or hatches',
        'Reroute systems where feasible',
        'Plan maintenance procedures carefully',
      ],
      costImpact:
          'Low — access improvements are usually manageable but inconvenient after completion.',
      proTips:
          'Always plan service access during design, not after installation.',
    ),
    IssueModel(
      id: '10',
      title: 'INCOMPATIBLE MATERIALS',
      stage: IssueStage.interiorWorks,
      priority: IssuePriority.medium,
      description:
          'Finishing materials used together are chemically or physically incompatible, leading to performance and durability issues.',
      whatWentWrong:
          'Materials with incompatible properties were combined in finishing works.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Lack of material compatibility checks',
        'Substitution of specified products',
        'Mixing products from different systems',
      ],
      consequences: '',
      consequencesPoints: [
        'Peeling, cracking, or discoloration',
        'Reduced durability of finishes',
        'Premature failure of surface layers',
      ],
      howItShouldBeDone:
          'Only compatible materials from approved systems must be used together, following manufacturer recommendations.',
      howToFix: '',
      howToFixPoints: [
        'Remove incompatible materials',
        'Replace with compatible systems',
        'Test material compatibility before reapplication',
      ],
      costImpact:
          'Medium — replacement may require partial removal of finishes.',
      proTips:
          'Always verify material compatibility before combining different products or systems.',
    ),
    IssueModel(
      id: '11',
      title: 'MISSING TEMPORARY DRAINAGE',
      stage: IssueStage.sitePreparation,
      priority: IssuePriority.medium,
      description:
          'Lack of temporary drainage during construction, leading to water accumulation and soil saturation on site.',
      whatWentWrong:
          'Temporary drainage measures were not installed to control surface and groundwater during construction.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Underestimating water impact during construction',
        'Lack of temporary works planning',
        'Reliance on permanent drainage only',
      ],
      consequences: '',
      consequencesPoints: [
        'Water accumulation on site',
        'Reduced soil stability',
        'Delays and rework during construction',
      ],
      howItShouldBeDone:
          'Temporary drainage must be installed to manage water flow until permanent systems are in place.',
      howToFix: '',
      howToFixPoints: [
        'Install temporary drains or pumps',
        'Redirect surface water away from work areas',
        'Maintain drainage until permanent solutions are completed',
      ],
      costImpact:
          'Medium — typically manageable but can escalate if ignored.',
      proTips:
          'Plan temporary drainage as part of early site works, especially in wet conditions.',
    ),
    IssueModel(
      id: '12',
      title: 'INCORRECT BEAM SIZING',
      stage: IssueStage.structure,
      priority: IssuePriority.high,
      description:
          'Structural beams are undersized or oversized, leading to inadequate load-bearing performance or material inefficiency.',
      whatWentWrong:
          'Beams were designed or installed with incorrect cross-section or span dimensions.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Errors in structural calculations',
        'Misinterpretation of design drawings',
        'Substitution of specified materials or sections',
      ],
      consequences: '',
      consequencesPoints: [
        'Excessive deflection or vibration',
        'Cracking in connected structural elements',
        'Risk of structural failure under load',
      ],
      howItShouldBeDone:
          'Beam sizes must be determined through structural calculations and installed exactly as specified in the design.',
      howToFix: '',
      howToFixPoints: [
        'Strengthen beams using additional supports or reinforcement',
        'Replace undersized beams where possible',
        'Perform structural assessment to verify safety',
      ],
      costImpact:
          'High — corrections often require significant structural work.',
      proTips:
          'Never modify beam dimensions without approval from a structural engineer.',
    ),
    IssueModel(
      id: '13',
      title: 'IMPROPER COLUMN ANCHORING',
      stage: IssueStage.structure,
      priority: IssuePriority.high,
      description:
          'Structural columns are not properly anchored, reducing stability and load transfer to the foundation.',
      whatWentWrong:
          'Columns were installed without proper anchoring or with anchors that do not meet design requirements.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Incorrect installation of anchor bolts',
        'Misalignment between columns and foundation',
        'Lack of inspection before fixing columns',
      ],
      consequences: '',
      consequencesPoints: [
        'Reduced structural stability',
        'Increased risk of column movement or rotation',
        'Potential structural failure under load',
      ],
      howItShouldBeDone:
          'Columns must be anchored according to structural design, with correct positioning, embedment, and fixing methods.',
      howToFix: '',
      howToFixPoints: [
        'Install additional anchoring or reinforcement where possible',
        'Strengthen base connections using approved methods',
        'Perform structural assessment to verify safety',
      ],
      costImpact:
          'High — corrections are technically complex and may require structural intervention.',
      proTips:
          'Always inspect column anchoring before proceeding with upper structural elements.',
    ),
    IssueModel(
      id: '14',
      title: 'UNEVEN SLAB THICKNESS',
      stage: IssueStage.structure,
      priority: IssuePriority.medium,
      description:
          'Concrete slab thickness varies across the element, reducing structural performance and load distribution uniformity.',
      whatWentWrong:
          'The concrete slab was poured with inconsistent thickness due to improper level control.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Poor formwork preparation',
        'Inaccurate level setting',
        'Insufficient supervision during concrete placement',
      ],
      consequences: '',
      consequencesPoints: [
        'Reduced load-bearing capacity in thinner areas',
        'Increased cracking risk',
        'Difficulties during finishing works',
      ],
      howItShouldBeDone:
          'Slab thickness must be controlled using properly aligned formwork and continuous level checks during pouring.',
      howToFix: '',
      howToFixPoints: [
        'Grind or level surface irregularities where possible',
        'Strengthen thin areas if required',
        'Verify slab capacity through structural assessment',
      ],
      costImpact:
          'Medium — surface correction is possible, but structural issues may increase costs.',
      proTips:
          'Always check slab thickness at multiple points before concrete sets.',
    ),
    IssueModel(
      id: '15',
      title: 'MISSING ROOF VENTILATION',
      stage: IssueStage.roofAndFacade,
      priority: IssuePriority.medium,
      description:
          'Lack of proper roof ventilation, causing moisture buildup and reduced roof system durability.',
      whatWentWrong:
          'Roof ventilation openings or systems were not installed or were insufficient.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Underestimating the importance of ventilation',
        'Simplifying roof design',
        'Cost reduction during construction',
      ],
      consequences: '',
      consequencesPoints: [
        'Moisture accumulation in roof structure',
        'Condensation and mold formation',
        'Reduced lifespan of roofing materials',
      ],
      howItShouldBeDone:
          'Roof structures must include adequate ventilation to allow continuous air circulation and moisture removal.',
      howToFix: '',
      howToFixPoints: [
        'Install roof vents or ventilation gaps',
        'Improve airflow paths within the roof system',
        'Inspect and repair moisture-damaged areas',
      ],
      costImpact:
          'Medium — usually correctable, but delayed action increases repair scope.',
      proTips:
          'Proper roof ventilation significantly extends the life of roofing systems.',
    ),
    IssueModel(
      id: '16',
      title: 'THERMAL BRIDGES IN FACADE',
      stage: IssueStage.roofAndFacade,
      priority: IssuePriority.medium,
      description:
          'Discontinuities in facade insulation create thermal bridges, leading to heat loss and condensation issues.',
      whatWentWrong:
          'Facade insulation was installed with gaps or structural elements were left uninsulated, creating thermal bridges.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Poor insulation detailing',
        'Structural elements penetrating insulation layer',
        'Lack of thermal continuity planning',
      ],
      consequences: '',
      consequencesPoints: [
        'Increased heat loss',
        'Condensation and mold on interior surfaces',
        'Reduced energy efficiency',
      ],
      howItShouldBeDone:
          'Facade insulation must form a continuous thermal envelope without gaps or unprotected structural elements.',
      howToFix: '',
      howToFixPoints: [
        'Add insulation to affected areas',
        'Use thermal break elements where possible',
        'Improve interior insulation if exterior access is limited',
      ],
      costImpact:
          'Medium — corrections are usually possible but less effective after finishing works.',
      proTips:
          'Design facade insulation as a continuous system, paying special attention to junctions and anchors.',
    ),
    IssueModel(
      id: '17',
      title: 'WATER INGRESS AT JOINTS',
      stage: IssueStage.roofAndFacade,
      priority: IssuePriority.medium,
      description:
          'Water penetrates through poorly sealed joints, causing moisture damage to facade and structural elements.',
      whatWentWrong:
          'Joints between facade or roof elements were not properly sealed or detailed.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Inadequate joint sealing materials',
        'Poor workmanship during installation',
        'Ignoring movement and expansion requirements',
      ],
      consequences: '',
      consequencesPoints: [
        'Moisture penetration into building envelope',
        'Deterioration of materials behind the facade',
        'Mold and interior moisture issues',
      ],
      howItShouldBeDone:
          'All joints must be properly detailed and sealed using suitable materials that allow for movement and durability.',
      howToFix: '',
      howToFixPoints: [
        'Reseal joints with appropriate sealants',
        'Replace damaged joint materials',
        'Inspect surrounding areas for hidden moisture damage',
      ],
      costImpact:
          'Medium — repairs are usually manageable if detected early.',
      proTips:
          'Pay special attention to joints at corners, penetrations, and material transitions.',
    ),
    IssueModel(
      id: '18',
      title: 'CONDENSATION IN AIR DUCTS',
      stage: IssueStage.engineeringSystems,
      priority: IssuePriority.medium,
      description:
          'Moisture forms inside air ducts due to temperature differences and insufficient insulation or airflow control.',
      whatWentWrong:
          'Air ducts were installed without adequate insulation or proper control of air temperature and humidity.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Missing or insufficient duct insulation',
        'High humidity levels in the system',
        'Poor ventilation system design',
      ],
      consequences: '',
      consequencesPoints: [
        'Moisture accumulation inside ducts',
        'Mold growth and hygiene issues',
        'Reduced system efficiency and material damage',
      ],
      howItShouldBeDone:
          'Air ducts must be properly insulated and designed to prevent condensation under expected operating conditions.',
      howToFix: '',
      howToFixPoints: [
        'Add or improve duct insulation',
        'Adjust ventilation settings to reduce humidity',
        'Clean and dry affected duct sections',
      ],
      costImpact:
          'Medium — usually correctable, but prolonged condensation increases repair scope.',
      proTips:
          'Insulate ducts passing through unheated or humid spaces to prevent condensation.',
    ),
    IssueModel(
      id: '19',
      title: 'SOUND INSULATION GAPS',
      stage: IssueStage.interiorWorks,
      priority: IssuePriority.low,
      description:
          'Gaps or discontinuities in sound insulation reduce acoustic performance between spaces.',
      whatWentWrong:
          'Sound insulation was installed with gaps or incomplete coverage between partitions or floors.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Poor installation quality',
        'Incomplete detailing at joints and penetrations',
        'Underestimating acoustic requirements',
      ],
      consequences: '',
      consequencesPoints: [
        'Increased noise transmission',
        'Reduced acoustic comfort',
        'Complaints from occupants',
      ],
      howItShouldBeDone:
          'Sound insulation must be installed continuously, with all joints and penetrations properly sealed.',
      howToFix: '',
      howToFixPoints: [
        'Fill gaps with appropriate acoustic materials',
        'Improve sealing around joints and penetrations',
        'Add supplementary insulation where necessary',
      ],
      costImpact:
          'Low — usually easy to correct if finishes are still accessible.',
      proTips:
          'Pay close attention to joints and service penetrations when installing sound insulation.',
    ),
    IssueModel(
      id: '20',
      title: 'MISSING VAPOR BARRIER',
      stage: IssueStage.interiorWorks,
      priority: IssuePriority.medium,
      description:
          'Absence of a vapor barrier, allowing moisture to migrate into building elements and interior finishes.',
      whatWentWrong:
          'A vapor barrier was not installed or was omitted in areas where it is required.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Misunderstanding of moisture control principles',
        'Missing or unclear design details',
        'Cost-saving during interior works',
      ],
      consequences: '',
      consequencesPoints: [
        'Moisture accumulation within walls or ceilings',
        'Mold growth and indoor air quality issues',
        'Reduced durability of finishes and insulation',
      ],
      howItShouldBeDone:
          'A continuous vapor barrier must be installed on the correct side of insulation according to climate and design requirements.',
      howToFix: '',
      howToFixPoints: [
        'Install vapor barrier where accessible',
        'Seal joints and penetrations',
        'Monitor moisture levels if full correction is not possible',
      ],
      costImpact:
          'Medium — correction is feasible but becomes more complex after finishing works.',
      proTips:
          'Always verify vapor barrier placement before closing walls or ceilings.',
    ),
    IssueModel(
      id: '21',
      title: 'IGNORING GROUNDWATER LEVEL',
      stage: IssueStage.sitePreparation,
      priority: IssuePriority.high,
      description:
          'Failure to account for groundwater conditions, increasing the risk of flooding, soil instability, and foundation damage.',
      whatWentWrong:
          'Groundwater level was not assessed or considered during site planning and preparation.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Missing geotechnical investigation',
        'Assumption that groundwater is not present',
        'Cost-saving at early project stages',
      ],
      consequences: '',
      consequencesPoints: [
        'Flooding of excavation pits',
        'Reduced soil bearing capacity',
        'Long-term foundation moisture problems',
      ],
      howItShouldBeDone:
          'Groundwater levels must be identified through site investigation and incorporated into foundation and drainage design.',
      howToFix: '',
      howToFixPoints: [
        'Install temporary or permanent drainage systems',
        'Adjust foundation type or depth if required',
        'Monitor groundwater levels during construction',
      ],
      costImpact:
          'High — mitigation measures are complex and often expensive once construction has started.',
      proTips:
          'Always include groundwater assessment in early geotechnical surveys.',
    ),
    IssueModel(
      id: '22',
      title: 'MISSING FOUNDATION WATERPROOFING',
      stage: IssueStage.foundation,
      priority: IssuePriority.high,
      description:
          'Absence of proper waterproofing on foundation elements, allowing moisture penetration into the structure.',
      whatWentWrong:
          'Foundation waterproofing was not installed or was completely omitted during construction.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Cost-saving during early construction stages',
        'Underestimating moisture impact',
        'Lack of coordination between trades',
      ],
      consequences: '',
      consequencesPoints: [
        'Moisture penetration into foundation and basement areas',
        'Mold and dampness inside the building',
        'Reduced durability of structural materials',
      ],
      howItShouldBeDone:
          'Foundation elements must be protected with a continuous waterproofing system appropriate to soil and moisture conditions.',
      howToFix: '',
      howToFixPoints: [
        'Apply external or internal waterproofing systems',
        'Improve drainage around the foundation',
        'Seal visible leaks and joints',
      ],
      costImpact:
          'High — repairs are often labor-intensive and difficult after construction.',
      proTips:
          'Install foundation waterproofing before backfilling to ensure full coverage and proper inspection.',
    ),
    IssueModel(
      id: '23',
      title: 'NO CAPILLARY BREAK',
      stage: IssueStage.foundation,
      priority: IssuePriority.high,
      description:
          'Absence of a capillary break, allowing moisture to rise from the ground into foundation and structural elements.',
      whatWentWrong:
          'A capillary break was not installed between the ground and the foundation structure.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Lack of awareness of moisture control principles',
        'Missing detail in design or drawings',
        'Cost-cutting during foundation works',
      ],
      consequences: '',
      consequencesPoints: [
        'Rising damp in foundation and walls',
        'Increased moisture inside the building',
        'Long-term material degradation',
      ],
      howItShouldBeDone:
          'A proper capillary break must be installed to prevent moisture migration from the ground into the structure.',
      howToFix: '',
      howToFixPoints: [
        'Install internal or external moisture barriers where possible',
        'Improve drainage and reduce ground moisture levels',
        'Apply remedial damp-proofing systems',
      ],
      costImpact:
          'High — corrective measures are often limited and expensive after construction.',
      proTips:
          'Always include a capillary break in foundation details, especially in moisture-prone soils.',
    ),
    IssueModel(
      id: '24',
      title: 'POOR CONCRETE CURING',
      stage: IssueStage.foundation,
      priority: IssuePriority.medium,
      description:
          'Inadequate curing of concrete, resulting in reduced strength and long-term durability issues.',
      whatWentWrong:
          'Concrete was not cured properly after placement, leading to premature moisture loss.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Lack of curing plan on site',
        'Rushed construction schedule',
        'Ignoring weather conditions during curing',
      ],
      consequences: '',
      consequencesPoints: [
        'Reduced concrete strength',
        'Surface cracking and dusting',
        'Increased long-term deterioration',
      ],
      howItShouldBeDone:
          'Concrete must be cured under controlled moisture and temperature conditions for the required period.',
      howToFix: '',
      howToFixPoints: [
        'Apply curing compounds or wet curing methods',
        'Repair surface defects if present',
        'Monitor concrete performance over time',
      ],
      costImpact:
          'Medium — surface repairs are possible, but strength loss cannot always be fully restored.',
      proTips:
          'Always plan concrete curing in advance, especially in hot, cold, or windy conditions.',
    ),
    IssueModel(
      id: '25',
      title: 'COLD JOINTS IN CONCRETE',
      stage: IssueStage.foundation,
      priority: IssuePriority.high,
      description:
          'Unintended joints formed between concrete pours, weakening the structural continuity of the element.',
      whatWentWrong:
          'Concrete placement was interrupted, causing poor bonding between successive pours.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Delays between concrete pours',
        'Insufficient workforce or equipment',
        'Poor planning of concrete delivery',
      ],
      consequences: '',
      consequencesPoints: [
        'Reduced structural strength',
        'Increased permeability at joint locations',
        'Cracking and long-term durability issues',
      ],
      howItShouldBeDone:
          'Concrete should be placed continuously or joints must be properly prepared and treated to ensure bonding.',
      howToFix: '',
      howToFixPoints: [
        'Inject bonding agents or repair mortars at joints',
        'Strengthen affected areas if necessary',
        'Monitor joints for cracking and leakage',
      ],
      costImpact:
          'High — structural repairs can be complex and costly.',
      proTips:
          'Plan concrete pours carefully to avoid interruptions during placement.',
    ),
    IssueModel(
      id: '26',
      title: 'UNREINFORCED WALL OPENINGS',
      stage: IssueStage.structure,
      priority: IssuePriority.medium,
      description:
          'Wall openings lack proper reinforcement, weakening the structural integrity of the surrounding wall area.',
      whatWentWrong:
          'Openings for doors, windows, or services were created without the required structural reinforcement.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Missing reinforcement details in drawings',
        'On-site modifications without engineering review',
        'Underestimating the structural role of openings',
      ],
      consequences: '',
      consequencesPoints: [
        'Cracking around openings',
        'Localized load redistribution',
        'Reduced wall stability over time',
      ],
      howItShouldBeDone:
          'All wall openings must be reinforced according to structural design to properly transfer loads around the opening.',
      howToFix: '',
      howToFixPoints: [
        'Install additional reinforcement or lintels',
        'Strengthen surrounding wall sections',
        'Assess structural safety if cracks are already present',
      ],
      costImpact:
          'Medium — reinforcement is usually possible but becomes harder after finishing works.',
      proTips:
          'Never cut or modify wall openings without confirming reinforcement requirements.',
    ),
    IssueModel(
      id: '27',
      title: 'POOR FACADE ANCHORING',
      stage: IssueStage.roofAndFacade,
      priority: IssuePriority.high,
      description:
          'Facade elements are inadequately anchored, increasing the risk of detachment and structural instability.',
      whatWentWrong:
          'Facade panels or cladding were installed with insufficient or incorrect anchoring.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Incorrect anchor selection or spacing',
        'Ignoring load and wind requirements',
        'Poor installation quality',
      ],
      consequences: '',
      consequencesPoints: [
        'Movement or detachment of facade elements',
        'Safety hazards for occupants and surroundings',
        'Accelerated facade deterioration',
      ],
      howItShouldBeDone:
          'Facade anchoring must comply with design specifications, load calculations, and manufacturer requirements.',
      howToFix: '',
      howToFixPoints: [
        'Reinforce or replace anchoring systems',
        'Secure loose facade elements',
        'Conduct facade load and safety assessment',
      ],
      costImpact:
          'High — repairs often involve partial facade dismantling and safety measures.',
      proTips:
          'Always verify facade anchoring details and installation quality before final acceptance.',
    ),
    IssueModel(
      id: '28',
      title: 'INCORRECT PIPE SLOPE',
      stage: IssueStage.engineeringSystems,
      priority: IssuePriority.medium,
      description:
          'Pipes are installed with an incorrect slope, disrupting proper fluid flow and system performance.',
      whatWentWrong:
          'Pipes were installed without the required slope specified for proper drainage or flow.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Inaccurate installation or measurement',
        'Lack of understanding of system requirements',
        'Insufficient supervision during pipe installation',
      ],
      consequences: '',
      consequencesPoints: [
        'Poor drainage and blockages',
        'Increased risk of leaks and backflow',
        'Reduced system efficiency',
      ],
      howItShouldBeDone:
          'Pipes must be installed with a consistent slope according to system design and technical standards.',
      howToFix: '',
      howToFixPoints: [
        'Adjust pipe supports to correct slope',
        'Reinstall affected pipe sections if necessary',
        'Test system performance after correction',
      ],
      costImpact:
          'Medium — corrections are usually manageable if detected early.',
      proTips:
          'Always verify pipe slope before closing walls or floors.',
    ),
    IssueModel(
      id: '29',
      title: 'ELECTRICAL CABLE OVERHEATING RISK',
      stage: IssueStage.engineeringSystems,
      priority: IssuePriority.high,
      description:
          'Electrical cables are at risk of overheating due to improper sizing, installation, or load conditions.',
      whatWentWrong:
          'Electrical cables were installed without proper consideration of load, ventilation, or cable capacity.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Undersized cables for actual loads',
        'Bundling of cables without ventilation',
        'Additional loads added after installation',
      ],
      consequences: '',
      consequencesPoints: [
        'Cable insulation damage',
        'Increased fire risk',
        'Electrical system failure',
      ],
      howItShouldBeDone:
          'Cable sizing and installation must comply with electrical load calculations and allow adequate heat dissipation.',
      howToFix: '',
      howToFixPoints: [
        'Replace undersized cables',
        'Reduce electrical loads where possible',
        'Improve cable routing and ventilation',
      ],
      costImpact:
          'High — corrective work is critical for fire and safety prevention.',
      proTips:
          'Always verify cable loads and routing before commissioning electrical systems.',
    ),
    IssueModel(
      id: '30',
      title: 'IMPROPER FLOOR LEVELING',
      stage: IssueStage.interiorWorks,
      priority: IssuePriority.low,
      description:
          'Floor surfaces are not leveled correctly, affecting finish quality and usability.',
      whatWentWrong:
          'Floor leveling was performed inaccurately, resulting in uneven or sloped surfaces.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Inaccurate level setting',
        'Poor workmanship during screed application',
        'Rushed finishing works',
      ],
      consequences: '',
      consequencesPoints: [
        'Difficulties installing floor finishes',
        'Visible surface irregularities',
        'Reduced comfort and usability',
      ],
      howItShouldBeDone:
          'Floors must be leveled to specified tolerances using appropriate leveling methods and tools.',
      howToFix: '',
      howToFixPoints: [
        'Apply additional leveling compound',
        'Grind high spots where possible',
        'Verify levelness before installing finishes',
      ],
      costImpact:
          'Low — corrections are usually simple if addressed before finishing.',
      proTips:
          'Always check floor levelness after screed curing and before installing final finishes.',
    ),
    IssueModel(
      id: '31',
      title: 'UNPREPARED ACCESS',
      stage: IssueStage.sitePreparation,
      priority: IssuePriority.low,
      description:
          'Insufficient or improper access routes for construction machinery, causing delays and site damage.',
      whatWentWrong:
          'Access roads and working areas were not prepared to support construction machinery.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Poor site logistics planning',
        'Underestimating machinery requirements',
        'Attempt to reduce preparatory works',
      ],
      consequences: '',
      consequencesPoints: [
        'Delays in material delivery and works',
        'Damage to site surface and surroundings',
        'Increased equipment wear and downtime',
      ],
      howItShouldBeDone:
          'Access routes must be planned and prepared to safely support construction machinery and deliveries.',
      howToFix: '',
      howToFixPoints: [
        'Reinforce or stabilize access roads',
        'Define dedicated machinery routes',
        'Limit machinery movement until access is improved',
      ],
      costImpact:
          'Low — usually easy to correct with minimal additional cost.',
      proTips:
          'Plan site access early, considering the largest and heaviest machinery to be used.',
    ),
    IssueModel(
      id: '32',
      title: 'INCORRECT REBAR SPACING',
      stage: IssueStage.foundation,
      priority: IssuePriority.high,
      description:
          'Reinforcement bars are placed at incorrect spacing, reducing the structural capacity of the concrete element.',
      whatWentWrong:
          'Rebar was installed with spacing that does not comply with design specifications.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Misreading structural drawings',
        'Lack of supervision during reinforcement works',
        'Attempt to reduce material usage',
      ],
      consequences: '',
      consequencesPoints: [
        'Reduced load-bearing capacity',
        'Increased cracking risk',
        'Potential structural failure under load',
      ],
      howItShouldBeDone:
          'Reinforcement must be placed according to structural drawings, with correct spacing and cover.',
      howToFix: '',
      howToFixPoints: [
        'Expose and adjust reinforcement where possible',
        'Strengthen elements using additional reinforcement or overlays',
        'Perform structural assessment if correction is limited',
      ],
      costImpact:
          'High — correction is complex and may require structural reinforcement measures.',
      proTips:
          'Always inspect reinforcement layout before concrete placement.',
    ),
    IssueModel(
      id: '33',
      title: 'FOUNDATION INSULATION GAPS',
      stage: IssueStage.foundation,
      priority: IssuePriority.medium,
      description:
          'Discontinuities in foundation insulation, leading to heat loss and increased moisture-related issues.',
      whatWentWrong:
          'Foundation insulation was installed with gaps or incomplete coverage.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Poor installation quality',
        'Incorrect insulation layout',
        'Lack of inspection before backfilling',
      ],
      consequences: '',
      consequencesPoints: [
        'Thermal bridges and heat loss',
        'Increased condensation risk',
        'Reduced energy efficiency',
      ],
      howItShouldBeDone:
          'Foundation insulation must be installed continuously, with tight joints and full coverage as specified in the design.',
      howToFix: '',
      howToFixPoints: [
        'Seal or fill insulation gaps where accessible',
        'Add supplementary insulation if required',
        'Inspect insulation before covering works',
      ],
      costImpact:
          'Medium — repairs are usually manageable if detected early.',
      proTips:
          'Inspect foundation insulation thoroughly before backfilling to avoid hidden defects.',
    ),
    IssueModel(
      id: '34',
      title: 'LOAD-BEARING WALL MISALIGNMENT',
      stage: IssueStage.structure,
      priority: IssuePriority.high,
      description:
          'Load-bearing walls are constructed out of alignment, compromising structural load transfer and stability.',
      whatWentWrong:
          'Load-bearing walls were built out of plumb or not positioned according to design layout.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Inaccurate layout marking',
        'Lack of level and plumb control',
        'Rushed masonry or framing works',
      ],
      consequences: '',
      consequencesPoints: [
        'Uneven load distribution',
        'Increased stress on structural elements',
        'Cracking and long-term structural issues',
      ],
      howItShouldBeDone:
          'Load-bearing walls must be constructed strictly according to layout drawings, with continuous level and plumb checks.',
      howToFix: '',
      howToFixPoints: [
        'Realign walls if detected early in construction',
        'Strengthen affected areas with structural reinforcement',
        'Monitor cracks and deformation if correction is limited',
      ],
      costImpact:
          'High — correction is difficult and often requires structural intervention.',
      proTips:
          'Check wall alignment at every construction stage, not only after completion.',
    ),
    IssueModel(
      id: '35',
      title: 'INCORRECT ROOF SLOPE',
      stage: IssueStage.roofAndFacade,
      priority: IssuePriority.high,
      description:
          'Roof slope does not meet design or technical requirements, preventing proper water drainage.',
      whatWentWrong:
          'The roof was constructed with an insufficient or incorrect slope.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Errors in roof layout or measurements',
        'Misinterpretation of design requirements',
        'Attempt to simplify roof construction',
      ],
      consequences: '',
      consequencesPoints: [
        'Water accumulation on the roof',
        'Increased risk of leaks',
        'Premature deterioration of roofing materials',
      ],
      howItShouldBeDone:
          'Roof slope must comply with design specifications and material requirements to ensure effective water drainage.',
      howToFix: '',
      howToFixPoints: [
        'Adjust roof structure to achieve correct slope',
        'Install additional drainage measures if correction is limited',
        'Replace damaged roofing materials',
      ],
      costImpact:
          'High — structural adjustments are often complex and costly.',
      proTips:
          'Always verify roof slope before installing final roofing materials.',
    ),
    IssueModel(
      id: '36',
      title: 'IMPROPER FLASHING INSTALLATION',
      stage: IssueStage.roofAndFacade,
      priority: IssuePriority.high,
      description:
          'Flashing elements are installed incorrectly, allowing water penetration at roof and facade junctions.',
      whatWentWrong:
          'Flashing was installed with incorrect overlap, sealing, or positioning at critical junctions.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Poor detailing or unclear drawings',
        'Inadequate installation skills',
        'Rushed roofing or facade works',
      ],
      consequences: '',
      consequencesPoints: [
        'Water ingress at joints and penetrations',
        'Moisture damage to underlying structures',
        'Hidden leaks leading to long-term deterioration',
      ],
      howItShouldBeDone:
          'Flashing must be installed continuously and correctly at all junctions, following manufacturer and design requirements.',
      howToFix: '',
      howToFixPoints: [
        'Reinstall or replace incorrectly installed flashing',
        'Seal joints with appropriate waterproof materials',
        'Inspect adjacent areas for moisture damage',
      ],
      costImpact:
          'High — repairs often require partial dismantling of roof or facade elements.',
      proTips:
          'Always inspect flashing details before completing roof and facade finishes.',
    ),
    IssueModel(
      id: '37',
      title: 'INCORRECT GUTTER SLOPE',
      stage: IssueStage.roofAndFacade,
      priority: IssuePriority.low,
      description:
          'Gutters are installed with an incorrect slope, preventing proper water drainage from the roof.',
      whatWentWrong:
          'Gutters were installed without sufficient or consistent slope toward drainage points.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Inaccurate installation',
        'Lack of slope control during mounting',
        'Poor attention to drainage details',
      ],
      consequences: '',
      consequencesPoints: [
        'Standing water in gutters',
        'Increased risk of overflow and leaks',
        'Accelerated gutter deterioration',
      ],
      howItShouldBeDone:
          'Gutters must be installed with a continuous slope toward downpipes to ensure effective water flow.',
      howToFix: '',
      howToFixPoints: [
        'Adjust gutter brackets to correct slope',
        'Reinstall affected gutter sections',
        'Clean and test drainage after correction',
      ],
      costImpact:
          'Low — correction is simple and inexpensive if addressed early.',
      proTips:
          'Always check gutter slope with a level before final fixing.',
    ),
    IssueModel(
      id: '38',
      title: 'MISSING SHUT-OFF VALVES',
      stage: IssueStage.engineeringSystems,
      priority: IssuePriority.medium,
      description:
          'Absence of shut-off valves, making it impossible to isolate sections of the system for maintenance or emergencies.',
      whatWentWrong:
          'Shut-off valves were not installed at required locations within the plumbing system.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Incomplete system planning',
        'Attempt to reduce material and installation costs',
        'Overlooking maintenance and safety needs',
      ],
      consequences: '',
      consequencesPoints: [
        'Inability to stop water flow locally',
        'Increased damage during leaks or failures',
        'More complex and costly repairs',
      ],
      howItShouldBeDone:
          'Shut-off valves must be installed at key points to allow isolation of system sections when needed.',
      howToFix: '',
      howToFixPoints: [
        'Install shut-off valves at accessible locations',
        'Modify piping layout if required',
        'Test valve operation after installation',
      ],
      costImpact:
          'Medium — correction is straightforward but disruptive if systems are already enclosed.',
      proTips:
          'Always ensure shut-off valves are accessible and clearly marked.',
    ),
    IssueModel(
      id: '39',
      title: 'VENTILATION SHORT-CIRCUITING',
      stage: IssueStage.engineeringSystems,
      priority: IssuePriority.medium,
      description:
          'Supply and exhaust air paths are incorrectly arranged, causing fresh air to exit the system without proper circulation.',
      whatWentWrong:
          'Ventilation supply and exhaust openings were positioned too close or improperly routed, allowing air to bypass occupied spaces.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Poor ventilation layout design',
        'Lack of airflow analysis',
        'Incorrect installation of ducts or grilles',
      ],
      consequences: '',
      consequencesPoints: [
        'Poor indoor air quality',
        'Inefficient ventilation performance',
        'Increased energy consumption',
      ],
      howItShouldBeDone:
          'Ventilation systems must be designed to ensure proper air circulation through all occupied spaces before exhaust.',
      howToFix: '',
      howToFixPoints: [
        'Re-route ducts or relocate supply and exhaust points',
        'Adjust airflow balance',
        'Verify system performance through testing',
      ],
      costImpact:
          'Medium — correction is usually possible but may require duct modifications.',
      proTips:
          'Always check airflow paths during design and commissioning to avoid short-circuiting.',
    ),
    IssueModel(
      id: '40',
      title: 'CRACKS IN DRYWALL JOINTS',
      stage: IssueStage.interiorWorks,
      priority: IssuePriority.low,
      description:
          'Cracks appear at drywall joints due to improper joint treatment or structural movement.',
      whatWentWrong:
          'Drywall joints were finished incorrectly or without adequate reinforcement.',
      whyItHappens: '',
      whyItHappensPoints: [
        'Improper joint taping or compound application',
        'Insufficient drying time between layers',
        'Minor structural or thermal movement',
      ],
      consequences: '',
      consequencesPoints: [
        'Visible cracks in finished surfaces',
        'Reduced visual quality of interiors',
        'Recurrent cracking if underlying issues persist',
      ],
      howItShouldBeDone:
          'Drywall joints must be properly taped, filled, and finished using correct materials and techniques.',
      howToFix: '',
      howToFixPoints: [
        'Re-tape and re-finish affected joints',
        'Allow sufficient drying time between coats',
        'Monitor for recurring cracks',
      ],
      costImpact:
          'Low — cosmetic repair is straightforward and inexpensive.',
      proTips:
          'Use quality joint materials and avoid finishing joints before structural elements have stabilized.',
    ),
  ];
}
