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
	</xsl:template><xsl:template name="tkhaiHeader-DK_03TNDN_TT89">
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
						<b>[01]</b> Kỳ tính thuế: Lần phát sinh <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
				
				<tr/>
			</table>
			<br/>
				
			<table class="ttinnnt_table">
			<tr>
					<td class="align-l">
						<b>[04]</b> Mã số thuế thực hiện kê khai nộp thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
			<!-- Bên chuyển nhượng quyền lợi: -->
			
				<tr>
					<td><b> Bên chuyển nhượng quyền lợi:</b></td>
				</tr>
				<tr>
					<td><b>[05]</b>Tên tổ chức chuyển nhượng: <xsl:value-of select="$tkchinh/Header/BenChuyenNhuong/ct05"/> </td>
				</tr>
				<tr>
					<td colspan="3"><b>[06]</b> Mã số thuế (nếu có):<xsl:value-of select="$tkchinh/Header/BenChuyenNhuong/ct06"/></td>
				</tr>
				<tr>
					<td>
						<b>[07] </b> Địa chỉ trụ sở chính: <xsl:value-of select="$tkchinh/Header/BenChuyenNhuong/ct07"/>
					</td>
				</tr>
				<tr>
					<td><b>[08]</b> Hợp đồng dầu khí lô: <xsl:value-of select="$tkchinh/Header/BenChuyenNhuong/ct08"/> </td>
				</tr>
				<tr>
					<td><b>[09] </b> Hợp đồng chuyển nhượng số:  <xsl:value-of select="$tkchinh/Header/BenChuyenNhuong/ct09_so"/></td>
					<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/BenChuyenNhuong/ct09_ngay,'dd/mm/yyyy')"/></td>
				</tr>
				
				<!-- Bên nhận chuyển nhượng:: -->
				<tr>
					<td><b>Bên nhận chuyển nhượng:</b></td>
				</tr>
				<tr>
					<td><b>[10]</b>Tên tổ chức hoặc cá nhân nhận chuyển nhượng: <xsl:value-of select="$tkchinh/Header/BenNhanChuyenNhuong/ct10"/> </td>
				</tr>
				<tr>
					<td>
						<b>[11] </b> Địa chỉ trụ sở chính: <xsl:value-of select="$tkchinh/Header/BenNhanChuyenNhuong/ct11"/>
					</td>
				</tr>
				<tr>
					<td colspan="3"><b>[12]</b> Mã số thuế (đối với doanh nghiệp):<xsl:value-of select="$tkchinh/Header/BenNhanChuyenNhuong/ct12"/></td>
				</tr>
				
				<tr>
					<td><b>[13]</b> Mã số thuế hoặc số chứng minh nhân dân, số hộ chiếu (đối với cá nhân): <xsl:value-of select="$tkchinh/Header/BenNhanChuyenNhuong/ct13"/></td>
				</tr>
				
				
				<!-- ĐẠI LÝ THUẾ HOẶC ĐƠN VỊ ỦY QUYỀN: -->
				<xsl:if test="$ttkthue/DLyThue">
								<tr>
									<td colspan="3">
										<br/>
										[14] Tên đơn vị được uỷ quyền [<xsl:if test="$tkchinh/Header/CT14/donViUyQuyen = 'true' "> X </xsl:if>] hoặc <b>Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế </b> [<xsl:if test="$tkchinh/Header/CT14/daiLyThue = 'true' "> X </xsl:if>]: 
                                            <xsl:if test="$tkchinh/Header/CT14/donViUyQuyen = 'true' ">
												<xsl:value-of select="$tkchinh/Header/tendonViUyQuyen"/>
											</xsl:if>
											<xsl:if test="$tkchinh/Header/CT14/daiLyThue = 'true' ">
												<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
											</xsl:if>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										[15] Mã số thuế: 
										<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
									</td>
								</tr>
							<!--	<tr colspan="3">
									<td>
										<b>[16]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
									</td>
								</tr>
								<tr>
									<td>
										<b>[17]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
									</td>
									<td colspan="2">
										<b>[18] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
									</td>
								</tr>
								<tr>
									<td>
										<b>[19]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
									</td>
									<td>
										<b>[20]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
									</td>
									<td>
										<b>[21]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
									</td>
								</tr>-->
								<tr>
									<td>
										<b>[22] </b> Hợp đồng uỷ quyền hoặc Hợp đồng đại lý thuế, số:  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
									</td>
									<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3">
										<br/>
										<b>[14] Tên đơn vị được uỷ quyền</b> [<xsl:if test="$tkchinh/Header/CT14/donViUyQuyen = 'true' "> X </xsl:if>] hoặc <b>Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế  </b>[<xsl:if test="$tkchinh/Header/CT14/daiLyThue = 'true' "> X </xsl:if>]: 
                                            <xsl:if test="$tkchinh/Header/CT14/donViUyQuyen = 'true' = 'true' ">
												<xsl:value-of select="$tkchinh/Header/tendonViUyQuyen"/>
											</xsl:if>
											<xsl:if test="$tkchinh/Header/CT14/daiLyThue = 'true' "> </xsl:if>
										
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[15] Mã số thuế: </b>
									</td>
								</tr>
							<!--	<tr colspan="3">
									<td>
										<b>[16]</b> Địa chỉ: 
                                    </td>
								</tr>
								<tr>
									<td>
										<b>[17]</b> Quận/Huyện:
                                    </td>
									<td colspan="2">
										<b>[18] </b>Tỉnh/Thành phố:
                                    </td>
								</tr>
								<tr>
									<td>
										<b>[19]</b> Điện thoại: 
                                    </td>
									<td>
										<b>[20]</b> Fax: 
                                    </td>
									<td>
										<b>[21]</b> E-mail: 
                                    </td>
								</tr>-->
								<tr>
									<td>
										<b>[16] </b> Hợp đồng dịch vụ làm thủ tục về thuế hoặc hợp đồng ủy quyền: Số:  
                                    </td>
									<td colspan="2"> Ngày:
                                    </td>
								</tr>
							</xsl:if>
								<tr>
									<td><b>[17]</b> Tên tổ chức bị chuyển nhượng tại Việt Nam: <xsl:value-of select="$tkchinh/Header/ct17"/></td>
								</tr>
								<tr>
									<td><b>[18]</b> Mã số thuế:<xsl:value-of select="$tkchinh/Header/ct18"/></td>
								</tr>
								<tr>
									<td><b>[19]</b> Địa chỉ trụ sở chính: <xsl:value-of select="$tkchinh/Header/ct19"/></td>
								</tr>
								<tr>
									<td><b>[20]</b> Hợp đồng dầu khí lô: <xsl:value-of select="$tkchinh/Header/ct20"/></td>
								</tr>
								</table></div>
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
	   <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>	
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL" select="' '"/>
		<xsl:call-template name="tkhaiHeader-DK_03TNDN_TT89">
			<xsl:with-param name="mauTKhai" select="'03/TNDN-DK'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với thu nhập từ chuyển nhượng quyền lợi tham gia Hợp đồng dầu khí của tổ chức tiến hành hoạt động dầu khí theo quy định của Luật Dầu khí)'"/>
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
						   <td class="align-c"><b>(1)</b></td>
						   <td class="align-c"><b>(2)</b></td>
						   <td class="align-c"><b>(3)</b></td>
						   <td class="align-c"><b>(4)</b></td>
						   <td class="align-c"><b>(5)</b></td>						   
						 </tr>
						  <tr>
							<td class="align-c">1</td>
							<td class="align-l">Tỷ lệ quyền lợi chuyển nhượng</td>
							<td class="align-c">[21]</td>
							<td class="align-c">%</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct21)"/></td>
						  </tr> 
						  <tr>
							<td class="align-c">2</td>
							<td class="align-l">Giá chuyển nhượng</td>
							<td class="align-c">[22]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/ten_DonViTinh)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct22)"/></td>
						  </tr>
					     <tr>
							<td class="align-c">3</td>
							<td class="align-l">Giá mua của phần quyền lợi chuyển nhượng</td>
							<td class="align-c">[23]</td>
						    <td class="align-c"><xsl:value-of select="($tkchinh/ten_DonViTinh)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct23)"/></td>
   						  </tr>	
   						  <tr>
							<td class="align-c">4</td>
							<td class="align-l">Chi phí chuyển nhượng</td>
							<td class="align-c">[24]</td>
						    <td class="align-c"><xsl:value-of select="($tkchinh/ten_DonViTinh)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct24)"/></td>
   						  </tr>	
   						  <tr>
							<td class="align-c">5</td>
							<td class="align-l">Thu nhập từ hoạt động chuyển nhượng quyền lợi [25]=[22]-[23]-[24]</td>
							<td class="align-c">[25]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/ten_DonViTinh)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct25)"/></td>
   						  </tr>	
   						    <tr>
							<td class="align-c">6</td>
							<td class="align-l">Thuế suất</td>
							<td class="align-c">[26]</td>
							<td class="align-c">%</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct26)"/></td>
   						  </tr>	
   						  <tr>
							<td class="align-c">7</td>
							<td class="align-l">Số thuế thu nhập doanh nghiệp phải nộp [27]=[25]x[26]</td>
							<td class="align-c">[27]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/ten_DonViTinh)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct27)"/></td>
   						  </tr>					
   					</table>
			</div>
		</div>
		<table style="page-break-inside: avoid;" width="100%">
			<tr>
				<td>
					<xsl:call-template name="tkhaiFooter"/>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>
</xsl:stylesheet>