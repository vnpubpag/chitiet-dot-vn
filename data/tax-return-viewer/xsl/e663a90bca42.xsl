<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_01_TNS_DK_TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
                    </td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
							</div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="tentkhai">
						<xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
					</td>
				</tr>
				<tr>
					<td class="mtatentkhai">
						<div style="width:80% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				
					<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Khai lần đầu: [X] <b>[03] </b>Khai bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b>Khai lần đầu: [ ] <b>[03] </b>Khai bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				
				</tr>
			</table>
			<br/>
			<table class="ttinnnt_table">
				<tr>
					<td colspan="3">
						<b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[05] Mã số thuế: </b>
						<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[06]</b> Hợp đồng dầu khí lô: <xsl:value-of select="$tkchinh/Header/ct06"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[07]</b> Mã số thuế hợp đồng dầu khí: <xsl:value-of select="$tkchinh/Header/ct07"/>
					</td>
					</tr>
				
				<xsl:if test="$ttkthue/DLyThue">
								<tr>
									<td colspan="3">
										<br/>
										<b>[08] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế [<xsl:if test="$tkchinh/Header/CT08/daiLyThue = 'true' or $tkchinh/Header/CT08/daiLyThue = '1' "> X </xsl:if>] hoặc đơn vị được uỷ quyền [<xsl:if test="$tkchinh/Header/CT08/donViUyQuyen = 'true' or $tkchinh/Header/CT08/donViUyQuyen = '1' "> X </xsl:if>]:
                                            <xsl:if test="$tkchinh/Header/CT08/donViUyQuyen = 'true' or $tkchinh/Header/CT08/donViUyQuyen = '1'">
												<xsl:value-of select="$tkchinh/Header/tenDonViUyQuyen"/> 
											</xsl:if>
											<xsl:if test="$tkchinh/Header/CT08/daiLyThue = 'true'  or $tkchinh/Header/CT08/daiLyThue = '1' ">
												<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
											</xsl:if>
										</b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[09] Mã số thuế: </b>
										<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
									</td>
								</tr>
								<tr>
									<td colspan="3">
							<b>[10] </b>Hợp đồng dịch vụ làm thủ tục về thuế hoặc hợp đồng uỷ quyền: Số <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						
						 Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
								</tr>
				</xsl:if>
				<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3">
										<br/>
										<b>[08] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế [<xsl:if test="$tkchinh/Header/CT08/daiLyThue = 'true' "> X </xsl:if>]    hoặc đơn vị được uỷ quyền [<xsl:if test="$tkchinh/Header/CT08/donViUyQuyen = 'true' "> X </xsl:if>]:
                                            <xsl:if test="$tkchinh/Header/CT08/donViUyQuyen = 'true' ">
												<xsl:value-of select="$tkchinh/Header/tendonViUyQuyen"/>
											</xsl:if>
											<xsl:if test="$tkchinh/Header/CT08/daiLyThue = 'true' "> </xsl:if>
										</b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[09] Mã số thuế: </b>
									</td>
								</tr>
								<tr>
									<td>
										<b>[10] </b> Hợp đồng dịch vụ làm thủ tục về thuế hoặc hợp đồng uỷ quyền: Số 
                                    </td>
									<td colspan="2"> Ngày:
                                    </td>
								</tr>
				</xsl:if>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_TT89">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="20%">
					Họ và tên: <br/> <br/>
					Chứng chỉ nghiệp vụ chuyên môn về thuế số:
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/ <br/>Ký điện tử/ Xác nhận điện tử)</i>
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
	<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số  89/2026/TT-BTC ngày 30  tháng 06 năm 2026  của Bộ trưởng Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="' '"/>
		 <xsl:call-template name="tkhaiHeader_01_TNS_DK_TT89">
		<xsl:with-param name="mauTKhai" select="'01/TNS-DK'"/>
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
						   <td class="align-c"><b>Số tiền</b></td>
						 </tr>
						
						  <tr>
							<td class="align-c">1</td>
							<td class="align-l">Tiền thu hoa hồng chữ ký</td>
							<td class="align-c">[11]</td>
							<td class="align-c"><xsl:value-of select="$tkchinh/Header/ten_DonVi"/></td>

							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct11)"/></td>
						  </tr> 
						  <tr>
							<td class="align-c">2</td>
							<td class="align-l">Tiền thu hoa hồng phát hiện thương mại dầu, khí</td>
							<td class="align-c">[12]</td>
								<td class="align-c"><xsl:value-of select="$tkchinh/Header/ten_DonVi"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct12)"/></td>
						  </tr>
					     <tr>
							<td class="align-c">3</td>
							<td class="align-l">Tiền thu hoa hồng sản xuất</td>
							<td class="align-c">[13]</td>
						  <td class="align-c"><xsl:value-of select="$tkchinh/Header/ten_DonVi"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct13)"/></td>
   						  </tr>	
   						  <tr>
							<td class="align-c">4</td>
							<td class="align-l">Tiền đền bù do không thực hiện đầy đủ cam kết tối thiểu của nhà thầu trong hợp đồng dầu khí</td>
							<td class="align-c">[14]</td>
							<td class="align-c"><xsl:value-of select="$tkchinh/Header/ten_DonVi"/></td>					
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct14)"/></td>
   						  </tr>		
   						    <tr>
							<td class="align-c">5</td>
							<td class="align-l">Tiền đọc và sử dụng tài liệu dầu khí</td>
							<td class="align-c">[15]</td>
							<td class="align-c"><xsl:value-of select="$tkchinh/Header/ten_DonVi"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct15)"/></td>
   						  </tr>		
   						  <tr>
							<td class="align-c">6</td>
							<td class="align-l">Các khoản thu của nước chủ nhà đối với Lô PM3</td>
							<td class="align-c">[16]</td>
							<td class="align-c"><xsl:value-of select="$tkchinh/Header/ten_DonVi"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct16)"/></td>
   						  </tr>
   						 					
   					</table>
		 </div>		
      </div>	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter_TT89"/> 
		<div>         <b><u><i>Ghi chú:</i></u> </b></div> 
				<div><i>         - Chỉ tiêu [04]: Tên người nộp thuế là Tập đoàn Công nghiệp -  Năng lượng Quốc gia Việt Nam (Lô...).</i></div>
</td></tr>
</table>		
	</xsl:template>		
</xsl:stylesheet>