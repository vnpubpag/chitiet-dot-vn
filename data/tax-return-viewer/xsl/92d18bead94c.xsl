<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:lxslt="http://xml.apache.org/xslt" xmlns:msxsl="urn:schemas-microsoft-com:xslt" xmlns:result="http://www.example.com/results" extension-element-prefixes="result xsl xsi ihtkk" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau_"/>) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader-04TNDN-TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				<tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:choose>
							<xsl:when test="$ttkthue/TKhaiThue/loaiTKhai='B'">
								<b>[02]</b> Lần đầu: [ ] <b>[03]</b> Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]
							</xsl:when>
							<xsl:otherwise>
								<b>[02]</b> Lần đầu: [X] <b>[03]</b> Bổ sung lần thứ: [ ]
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
				<tr>
					<td>
						<br/>
						<table class="ttinnnt_table">
							<tr>
								<td colspan="3"><b>[04]</b> Tên người nộp thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/></td>
							</tr>
							<tr>
								<td colspan="3"><b>[05]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[06]</b> Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
								</td>
							</tr>
							<tr>
								<td colspan="3"><b>[07]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/></td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[08]</b> Hợp đồng dịch vụ làm thủ tục về thuế: Số <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/> ngày <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
								</td>
							</tr>
						</table>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<xsl:template name="tkhaiFooter_04TNDN_TT89">
		<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<br/>
		<span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./.</span>
		<div class="footer_div">
			<table>
				<tr>
					<td width="25%"><br/><b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b></td>
					<td width="30%"/>
					<td width="35%" class="align-c">
						<br/>
						<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
					</td>
				</tr>
				<tr>
					<td width="25%">Họ và tên:<br/><br/>Chứng chỉ nghiệp vụ chuyên môn về thuế số:</td>
					<td width="30%">
						<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/><br/><br/>
						<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
					</td>
					<td width="35%" class="align-c">
						<xsl:if test="$kskthue/TKhaiThue/ngayKy">
							<b>NGƯỜI NỘP THUẾ hoặc<br/>ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b><br/>
							<i>(Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
						</xsl:if>
					</td>
				</tr>
				<tr>
					<td width="25%"/>
					<td width="30%"/>
					<td width="35%" class="align-c"><br/><br/><xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/></td>
				</tr>
			</table>
			<br/>
			<div><i><b><u>Ghi chú:</u></b></i></div>
			<div><i>1. TNDN: Thu nhập doanh nghiệp;</i></div>
			<div><i>2. Chỉ tiêu [15]: NNT kê khai số thuế TNDN nộp thừa kỳ trước chuyển sang bù trừ với số thuế TNDN phải nộp kỳ này;</i></div>
			<div><i>3. Chỉ tiêu [16]: NNT kê khai số thuế TNDN đã tạm nộp trong năm tính đến thời hạn nộp hồ sơ khai quyết toán. Ví dụ: NNT có kỳ tính thuế từ 01/01/2026 đến 31/12/2026 thì số thuế TNDN đã tạm nộp trong năm là số thuế TNDN đã nộp tính đến hết ngày 31/3/2027.</i></div>
		</div>
	</xsl:template>
	

	<xsl:template match="/">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>

		<xsl:call-template name="tkhaiHeader-04TNDN-TT89">
			<xsl:with-param name="mauTKhai" select="'04/TNDN'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="ghuchuTK" select="' (Áp dụng đối với phương pháp tỷ lệ trên doanh thu)'"/>
		</xsl:call-template>

		<div class="ndungtkhai_div">
			<div class="content">
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>Chỉ tiêu</b></td>
						<td class="align-c"><b>Mã chỉ tiêu</b></td>
						<td class="align-c"><b>Số tiền</b></td>
					</tr>
					<tr>
						<td class="align-c"><i>(1)</i></td>
						<td class="align-c"><i>(2)</i></td>
						<td class="align-c"><i>(3)</i></td>
						<td class="align-c"><i>(4)</i></td>
					</tr>
					<tr>
						<td class="align-c">1</td>
						<td class="align-l">Doanh thu tính thuế thu nhập doanh nghiệp</td>
						<td class="align-c"><b>[11]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct11)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td class="align-l"><i>Trong đó:</i></td>
						<td class="align-c"/>
						<td class="align-r"/>
					</tr>
					<xsl:for-each select="$tkchinh/BangDoanhThu/CTietDoanhThu">
						<tr>
							<td class="align-c">
								<xsl:choose>
									<xsl:when test="normalize-space(stt) != ''">
										<xsl:value-of select="stt"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="concat('1.', position())"/>
									</xsl:otherwise>
								</xsl:choose>
							</td>
							<td class="align-l"><i><xsl:value-of select="tenChiTieu"/></i></td>
							<td class="align-c"><b><xsl:value-of select="maChiTieu"/></b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soTien)"/></td>
						</tr>
					</xsl:for-each>
					<tr>
						<td class="align-c">2</td>
						<td class="align-l">Số thuế TNDN phải nộp</td>
						<td class="align-c"><b>[12]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct12)"/></td>
					</tr>
					<tr>
						<td class="align-c">3</td>
						<td class="align-l">Số thuế TNDN được miễn, giảm</td>
						<td class="align-c"><b>[13]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct13)"/></td>
					</tr>
					<!-- BangSoThue is not displayed because it is absent from the issued 04/TNDN form. -->
					<tr>
						<td class="align-c">4</td>
						<td class="align-l">Số thuế TNDN phải nộp sau miễn, giảm ([14]=[12]-[13])</td>
						<td class="align-c"><b>[14]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct14)"/></td>
					</tr>
					<tr>
						<td class="align-c">5</td>
						<td class="align-l">Số thuế TNDN nộp thừa kỳ trước chuyển sang kỳ này (nếu có)</td>
						<td class="align-c"><b>[15]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct15)"/></td>
					</tr>
					<tr>
						<td class="align-c">6</td>
						<td class="align-l">Số thuế TNDN đã tạm nộp trong năm đến thời điểm quyết toán</td>
						<td class="align-c"><b>[16]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct16)"/></td>
					</tr>
					<tr>
						<td class="align-c">7</td>
						<td class="align-l">Chênh lệch giữa số thuế phải nộp và số thuế đã tạm nộp trong năm ([17]=[14]-[16])</td>
						<td class="align-c"><b>[17]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct17)"/></td>
					</tr>
					<tr>
						<td class="align-c">8</td>
						<td class="align-l">Số thuế TNDN còn phải nộp sau quyết toán ([18]=[14]-[15]-[16])</td>
						<td class="align-c"><b>[18]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct18)"/></td>
					</tr>
				</table>
			</div>
		</div>

		<table style="page-break-inside: avoid;width:100%">
			<tr>
				<td>
					<xsl:call-template name="tkhaiFooter_04TNDN_TT89"/>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>
</xsl:stylesheet>