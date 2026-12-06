<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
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
	</xsl:template><xsl:template name="tkhaiHeader-02TAIN-DK">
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
				        
						<td class="align-c"><b>[01]</b> Dầu thô: [ <xsl:if test="$tkchinh/Header/LoaiDauKhi/ct01 = 'true' or $tkchinh/Header/LoaiDauKhi/ct01 = '1' "> X </xsl:if>]     
                       <b> [02]</b> Condensate: [<xsl:if test="$tkchinh/Header/LoaiDauKhi/ct02 = 'true' or $tkchinh/Header/LoaiDauKhi/ct02 = '1' "> X </xsl:if>]      
                       <b>  [03]</b> Khí thiên nhiên: [<xsl:if test="$tkchinh/Header/LoaiDauKhi/ct03 = 'true' or $tkchinh/Header/LoaiDauKhi/ct03 = '1'"> X </xsl:if>]  </td>  
				</tr>
				<tr>
					<td class="align-c">
						<b>[04]</b> Kỳ tính thuế:<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[05]</b> Lần đầu: [x] <b>[06] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[05]</b> Lần đầu: [ ] <b>[06] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
				<tr>
					<td>
						<br/>
						<table class="ttinnnt_table">
							<tr>
								<td colspan="3">
									<b>[07] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									[08] Mã số thuế: 
									<xsl:value-of select="$ttkthue/NNT/mst"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									[09] Hợp đồng dầu khí lô: <xsl:value-of select="$tkchinh/Header/ct09"/>
								</td>
							</tr>
							<xsl:if test="$ttkthue/DLyThue">
								<tr>
									<td colspan="4">
										<br/>
										<b>[10] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có) :</b>
                                            <xsl:if test="$tkchinh/Header/CT10/donViUyQuyen = 'true' or $tkchinh/Header/CT10/donViUyQuyen = '1'">
												<xsl:value-of select="$tkchinh/Header/tenDonViUyQuyen"/> 
											</xsl:if>
											<xsl:if test="$tkchinh/Header/CT10/daiLyThue = 'true'  or $tkchinh/Header/CT10/daiLyThue = '1' ">
												<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
											</xsl:if>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										[11] Mã số thuế: 
										<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
									</td>
								</tr>
								<tr>
									<td colspan="2">
										[12] Hợp đồng dịch vụ làm thủ tục về thuế, số: <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
									</td>
									<td colspan="2"> ngày <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd')"/>
									tháng <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'mm')"/>
									năm <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'yyyy')"/>
									</td>
								</tr>
							</xsl:if>
						<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3">
										<br/>
										<b>[10] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có) :</b>
                                            <xsl:if test="$tkchinh/Header/CT10/donViUyQuyen = 'true' or $tkchinh/Header/CT10/donViUyQuyen = '1'">
												<xsl:value-of select="$tkchinh/Header/tenDonViUyQuyen"/>
											</xsl:if>
											<xsl:if test="$tkchinh/Header/CT10/daiLyThue = 'true' "> </xsl:if>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										[11] Mã số thuế: 
									</td>
								</tr>
								<tr>
									<td colspan="3">
									[12] Hợp đồng dịch vụ làm thủ tục về thuế, số:     
									 ngày   
									 tháng   
									 năm
                                    </td>
								</tr>
							</xsl:if>
						</table>
					</td>
				</tr>
			</table>
		</div>
		<div class="giahan_div">
			<xsl:if test="$ttkthue/TKhaiThue/giaHan">
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = 'true' ">
					<table>
						<tr>
							<td>[X]Gia hạn
                            </td>
						</tr>
						<tr>
							<td>Trường hợp được gia hạn: <xsl:value-of select="$tkchinh/lyDoGiaHan"/>
							</td>
						</tr>
					</table>
				</xsl:if>
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = '' ">
					<table>
						<tr>
							<td>[]Gia hạn
                            </td>
						</tr>
					</table>
				</xsl:if>
			</xsl:if>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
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
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số  89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
 <xsl:call-template name="tkhaiHeader-02TAIN-DK">
		<xsl:with-param name="mauTKhai" select="'02/TNDN-PSC'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
            <div class="content">
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>Chỉ tiêu</b></td>
						<td class="align-c"><b>Mã chỉ tiêu</b></td>
						<td class="align-c"><b>Đơn vị tính</b></td>
						<td class="align-c"><b>Giá trị</b></td>
					</tr>
					<tr>
						<td class="align-c">(1)</td>
						<td class="align-c">(2)</td>
						<td class="align-c">(3)</td>
						<td class="align-c">(4)</td>
						<td class="align-c">(5)</td>
					</tr>
					<tr>
						<td class="align-c"><b> A </b></td>
						<td><b>Xác định thu nhập chịu thuế theo thuế suất hợp đồng dầu khí</b></td>
					</tr>
					<tr>
						<td class="align-c">1</td>
						<td>Tổng doanh thu chịu thuế TNDN trong kỳ tính thuế</td>
						<td class="align-c"><b>[13]</b></td>
						<td class="align-c">USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct13)"/></td>
					</tr>
					<tr>
						<td class="align-c">2</td>
						<td>Tổng chi phí được phép thu hồi lũy kế</td>
						<td class="align-c"><b>[14]</b></td>
						<td class="align-c">USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct14)"/></td>
					</tr>
						<tr>
						<td class="align-c">3</td>
						<td>Chi phí được trừ khi xác định thu nhập chịu thuế: [15] = [15a]+[15b]</td>
						<td class="align-c"><b>[15]</b></td>
						<td class="align-c">USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct15)"/></td>
					</tr>
					<tr>
						<td class="align-c"><i>3.1</i></td>
						<td><i> + Chi phí được phép thu hồi trong năm quyết toán</i></td>
						<td class="align-c"><b>[15a]</b></td>
						<td class="align-c">USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct15a)"/></td>
					</tr>
					<tr>
						<td class="align-c"><i>3.2</i></td>
						<td><i>+ Chi phí được trừ khác</i></td>
						<td class="align-c"><b>[15b]</b></td>
						<td class="align-c">USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct15b)"/></td>
					</tr>
					<tr>
						<td class="align-c">4</td>
						<td>Tổng chi phí đã thu hồi luỹ kế đến hết năm quyết toán</td>
						<td class="align-c"><b>[16]</b></td>
						<td class="align-c">USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct16)"/></td>
					</tr>
					<tr>
						<td class="align-c">5</td>
						<td>Tổng chi phí còn được phép thu hồi chuyển sang kỳ sau [17]=[14]-[16]</td>
						<td class="align-c"><b>[17]</b></td>
		                <td class="align-c">USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct17)"/></td>
					</tr>
					<tr>
						<td class="align-c">6</td>
						<td>Thu nhập từ hoạt động dầu khí [18]=[13]-[15]</td>
						<td class="align-c"><b>[18]</b></td>
						<td class="align-c">USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct18)"/></td>
					</tr>
					<tr>
						<td class="align-c">7</td>
						<td>Thu nhập khác liên quan trực tiếp đến hoạt động dầu khí</td>
						<td class="align-c"><b>[19]</b></td>
						<td class="align-c">USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct19)"/></td>
					</tr>
					<tr>
						<td class="align-c">8</td>
						<td>Tổng thu nhập chịu thuế [20]=[18]+[19]</td>
						<td class="align-c"><b>[20]</b></td>
						<td class="align-c">USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct20)"/></td>
					</tr>
					<tr>
						<td class="align-c">9</td>
						<td>Thuế suất thuế TNDN hoạt động dầu khí</td>
						<td class="align-c"><b>[21]</b></td>
						<td class="align-c">%</td>
					      <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct21)"/></td>
					</tr>
					<tr>
						<td class="align-c"><b>B</b></td>
						<td><b>Xác định thu nhập chịu thuế hoạt động khác</b></td>
					</tr>
					<tr>
						<td class="align-c">10</td>
						<td>Thu nhập chịu thuế hoạt động khác</td>
						<td class="align-c"><b>[22]</b></td>
						<td class="align-c">USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct22)"/></td>
					</tr>
					<tr>
						<td class="align-c">11</td>
						<td>Thuế suất thuế TNDN hoạt động khác</td>
						<td class="align-c"><b>[23]</b></td>
						 <td class="align-c">%</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct23)"/></td>
					</tr>
					<tr>
						<td class="align-c"><b>C</b></td>
						<td><b>Xác định thuế TNDN phải nộp</b></td>
					</tr>
					<tr>
						<td class="align-c">12</td>
						<td>Số thuế TNDN phải nộp [24]=[20]x[21]+[22]x[23]</td>
						<td class="align-c"><b>[36]</b></td>
						<td class="align-c">USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct24)"/></td>
					</tr>
					<tr>
						<td class="align-c">13</td>
						<td>Số thuế TNDN được miễn hoặc giảm </td>
						<td class="align-c"><b>[25]</b></td>
					    <td class="align-c">USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct25)"/></td>
					</tr>
						<tr>
						<td class="align-c">14</td>
						<td>Số thuế TNDN phải nộp theo quyết toán [26]=[24]-[25] </td>
						<td class="align-c"><b>[26]</b></td>
					    <td class="align-c">USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct26)"/></td>
					</tr>
						<tr>
						<td class="align-c">15</td>
						<td>Số thuế TNDN tạm tính đã kê khai trong kỳ </td>
						<td class="align-c"><b>[27]</b></td>
					    <td class="align-c">USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct27)"/></td>
					</tr>
						<tr>
						<td class="align-c">16</td>
						<td>Chênh lệch giữa số thuế TNDN phải nộp theo quyết toán với số đã kê khai trong kỳ tính thuế [28]=[26]-[27] </td>
						<td class="align-c"><b>[28]</b></td>
					    <td class="align-c">USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct28)"/></td>
					</tr>
					
					</table>
					<xsl:call-template name="tkhaiFooter"/>
					<br/>
				<div>         <b><u><i>Ghi chú:</i></u> </b></div> 
				<div><i>         - Chỉ tiêu [07]: Tên người nộp thuế là tên người điều hành, doanh nghiệp liên doanh, công ty điều hành chung.   </i></div>
				<div><i>         - Trường hợp một NNT khai thác đồng thời dầu thô, condensate và khí thiên nhiên thì kê khai thành từng tờ khai riêng biệt..</i></div>
				<div><i>         - USD: đô la Mỹ; VND: đồng Việt Nam. </i></div>
				<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>

				</div>

		</div>
	</xsl:template>		
</xsl:stylesheet>