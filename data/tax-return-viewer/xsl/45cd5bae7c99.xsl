<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="BieuNguDatNuoc">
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
				<!--<div style="width:80% ">-->
					<xsl:value-of select="$ghuchuTK_"/>
				<!--</div>-->
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_02_KK_TNCN_TT80">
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
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung  lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			</table>
			<table class="ttinnnt_table" width="100%">
				<br/>
				<tr>
					<td colspan="3">
						<b>[04] Tên người nộp thuế: </b><xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05] Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[06] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[07]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
					</td>
					<td colspan="2">
						<b>[08]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[09] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
					<td>
						<b>[10] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
					</td>
					<td>
						<b>[11]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[12] Tên tổ chức trả thu nhập: </b><xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct12_ten"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[13] </b>Mã số thuế: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct13_mst"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[14] </b> Địa chỉ: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct14_dchi"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[15]</b> Quận/Huyện: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct15_tenHuyen"/>
					</td>
					<td colspan="2">
						<b>[16]</b> Tỉnh/Thành phố: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct16_tenTinh"/>
					</td>
				</tr>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<b>[17] Tên đại lý thuế (nếu có): </b>
								<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[18] </b> Mã số thuế:
								<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[19] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<b>[17] Tên đại lý thuế (nếu có): </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[18] Mã số thuế: </b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[19] </b> Hợp đồng đại lý thuế: Số  
                        </td>
						<td> Ngày:
                        </td>
					</tr>
				</xsl:if>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>  Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
		
			<tr>
				
				<td width="25%">
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b><br/> 					
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/> <br/> <br/>	
					Chứng chỉ hành nghề số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<td width="15%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="55%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="55%" style="text-align:center"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29/9/2021 của Bộ trưởng Bộ Tài chính)'"/>
		 <xsl:call-template name="tkhaiHeader_02_KK_TNCN_TT80">
		<xsl:with-param name="mauTKhai" select="'02/KK-TNCN'"/>
		<xsl:with-param name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29/9/2021 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với cá nhân cư trú và cá nhân không cư trú có thu nhập từ tiền lương, tiền công khai thuế trực tiếp với cơ quan thuế)'"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
							<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>

					<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c" colspan="2"><b>Chỉ tiêu</b></td>
							<td class="align-c"><b>Mã chỉ tiêu</b></td>
							<td class="align-c"><b>Số tiền</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>I</b></td>
							<td colspan="4"><b>Cá nhân cư trú có thu nhập từ tiền lương, tiền công:</b></td>
						</tr>
						<tr>
							<td class="align-c">1</td>
							<td colspan="2">Tổng thu nhập chịu thuế phát sinh trong kỳ</td>
							<td class="align-c"><b>[20]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanCuTru/ct20)"/></td>
						</tr>
						<tr>
						    <td class="align-c">2</td>
							<td colspan="2">Trong đó: Thu nhập chịu thuế được miễn giảm theo Hiệp định</td>
							<td class="align-c"><b>[21]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanCuTru/ct21)"/></td>
						</tr>
						<tr>
							<td rowspan="6" class="align-c">3</td>
							<td colspan="2">Tổng các khoản giảm trừ ([22]=[23]+[24]+[25]+[26]+[27])</td>
							<td class="align-c"><b>[22]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanCuTru/ct22)"/></td>
						</tr>
						<tr>
							<td class="align-c">a</td>
							<td>Cho bản thân</td>
							<td class="align-c"><b>[23]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanCuTru/ct23)"/></td>
						</tr>
						<tr>
							<td class="align-c">b</td>
							<td>Cho người phụ thuộc</td>
							<td class="align-c"><b>[24]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanCuTru/ct24)"/></td>
						</tr>
						<tr>
							<td class="align-c">c</td>
							<td>Cho từ thiện, nhân đạo, khuyến học</td>
							<td class="align-c"><b>[25]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanCuTru/ct25)"/></td>
						</tr>
						<tr>
							<td class="align-c">d</td>
							<td>Các khoản đóng bảo hiểm được trừ</td>
							<td class="align-c"><b>[26]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanCuTru/ct26)"/></td>
						</tr>
						<tr>
							<td class="align-c">e</td>
							<td>Khoản đóng quỹ hưu trí tự nguyện được trừ</td>
							<td class="align-c"><b>[27]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanCuTru/ct27)"/></td>
						</tr>
						<tr>
							<td class="align-c">4</td>
							<td colspan="2">Tổng thu nhập tính thuế ([28]= [20]-[21]-[22])</td>
							<td class="align-c"><b>[28]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanCuTru/ct28)"/></td>
						</tr>
						<tr>
							<td class="align-c">5</td>
							<td colspan="2">Tổng số thuế thu nhập cá nhân phát sinh trong kỳ</td>
							<td class="align-c"><b>[29]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanCuTru/ct29)"/></td>
						</tr>
						<tr>
							<td class="align-c"><b>II</b></td>
							<td colspan="4"><b>Cá nhân không cư trú có thu nhập từ tiền lương, tiền công:</b></td>
						</tr>
						<tr>
							<td class="align-c">1</td>
							<td colspan="2">Tổng thu nhập tính thuế</td>
							<td class="align-c"><b>[30]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKhongCuTru/ct30)"/></td>
						</tr>
						<tr>
							<td class="align-c">2</td>
							<td colspan="2">Mức thuế suất</td>
							<td class="align-c"><b>[31]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKhongCuTru/ct31)"/></td>
						</tr>
						<tr>
							<td class="align-c">3</td>
							<td colspan="2">Tổng số thuế thu nhập cá nhân phải nộp</td>
							<td class="align-c"><b>[32]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKhongCuTru/ct32)"/></td>
						</tr>
					</table>
		</div>	
		</div>
			<xsl:call-template name="tkhaiFooter"/>
			<div><b><u><i>Ghi chú: </i></u> </b></div>
		<div><i>1. Cá nhân cư trú và cá nhân không cư trú có thu nhập từ tiền lương, tiền công khai thuế trực tiếp với cơ quan thuế theo Tờ khai này bao gồm:</i></div>
		<div><i>- Cá nhân cư trú/không cư trú có thu nhập từ tiền lương, tiền công do các tổ chức Quốc tế, Đại sứ quán, Lãnh sự quán tại Việt Nam trả nhưng chưa thực hiện khấu trừ thuế;</i></div>
		<div><i>- Cá nhân cư trú có thu nhập từ tiền lương, tiền công do các tổ chức, cá nhân trả từ nước ngoài; </i></div>
		<div><i>- Cá nhân không cư trú có thu nhập từ tiền lương, tiền công phát sinh tại Việt Nam nhưng nhận tại nước ngoài;</i></div>
		<div><i>- Cá nhân có thu nhập từ tiền lương, tiền công do nhận cổ phiếu thưởng khi chuyển nhượng.</i></div>
		<div><i>2. Trường hợp cá nhân được miễn, giảm thuế theo Hiệp định tránh đánh thuế hai lần thì nộp hồ sơ khai thuế của lần khai thuế đầu tiên cùng với Hồ sơ thông báo miễn, giảm thuế theo Hiệp định theo quy định.</i></div>
		
			<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>