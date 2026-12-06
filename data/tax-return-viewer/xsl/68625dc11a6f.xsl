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
	</xsl:template><xsl:template name="tkhaiHeader-02PTHU-DK">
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
                       <b> [02]</b> Condensate: [<xsl:if test="$tkchinh/Header/LoaiDauKhi/ct02 = 'true' or $tkchinh/Header/LoaiDauKhi/ct02 = '1' "> X </xsl:if>] </td>  
				</tr>
				<tr>
					<td class="align-c">
						<b>[03]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[03a]</b> Lần đầu: [x]    <b>[03b] </b>Bổ sung lần thứ: [ ]   
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[03a]</b> Lần đầu: [ ]        <b>[03b] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			</table>	
				<tr>
					<td>
						<br/>
						<table class="ttinnnt_table">
							<tr>
								<td colspan="3">
									<b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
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
								<td colspan="3">
									<b>[09] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>  
								
									<b>[10] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>  
								
									<b>[11]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[12]</b> Hợp đồng dầu khí lô: <xsl:value-of select="$tkchinh/Header/ct12"/>
								</td>
							</tr>
							<xsl:if test="$ttkthue/DLyThue">
								<tr>
									<td colspan="3">
										<br/>
										<b>[13] Tên đơn vị được uỷ quyền [<xsl:if test="$tkchinh/Header/CT13/donViUyQuyen = 'true' or $tkchinh/Header/CT13/donViUyQuyen = '1' "> X </xsl:if>]   hoặc Đại lý thuế [<xsl:if test="$tkchinh/Header/CT13/daiLyThue = 'true' or $tkchinh/Header/CT13/daiLyThue = '1' "> X </xsl:if>]:
                                            <xsl:if test="$tkchinh/Header/CT13/donViUyQuyen = 'true' or $tkchinh/Header/CT13/donViUyQuyen = '1'">
												<xsl:value-of select="$tkchinh/Header/tenDonViDuocUyQuyen"/> 
											</xsl:if>
											<xsl:if test="$tkchinh/Header/CT13/daiLyThue = 'true'  or $tkchinh/Header/CT13/daiLyThue = '1' ">
												<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
											</xsl:if>
										</b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[14] Mã số thuế: </b>
										<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
									</td>
								</tr>
								<tr colspan="3">
									<td>
										<b>[15]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
									</td>
								</tr>
								<tr>
									<td>
										<b>[16]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
									</td>
									<td colspan="2">
										<b>[17] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
									</td>
								</tr>
								<tr>
								<td colspan="3">
										<b>[18]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>  
								
										<b>[19]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>  
									
										<b>[20]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
									</td>
								</tr>
								<tr>
									<td colspan="3">
							<b>[21] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						
						 <b>[22] </b> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
								</tr>
							</xsl:if>
							<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3">
										<br/>
										<b>[06] Tên đơn vị được uỷ quyền [<xsl:if test="$tkchinh/Header/CT13/donViUyQuyen = 'true' or $tkchinh/Header/CT13/donViUyQuyen = '1' "> X </xsl:if>]   hoặc Đại lý thuế [<xsl:if test="$tkchinh/CT13/daiLyThue = 'true' or $tkchinh/CT13/daiLyThue = '1' "> X </xsl:if>]:
                                            <xsl:if test="$tkchinh/Header/CT13/donViUyQuyen = 'true' or $tkchinh/Header/CT13/donViUyQuyen = '1'">
												<xsl:value-of select="$tkchinh/Header/tenDonViDuocUyQuyen"/> 
											</xsl:if>
											<xsl:if test="$tkchinh/CT13/daiLyThue = 'true'  or $tkchinh/CT13/daiLyThue = '1' ">
												<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
											</xsl:if>
										</b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[14] Mã số thuế: </b>
									</td>
								</tr>
								<tr colspan="3">
									<td>
										<b>[15]</b> Địa chỉ: 
                                    </td>
								</tr>
								<tr>
									<td>
										<b>[16]</b> Quận/Huyện: 
                                    </td>
									<td colspan="2">
										<b>[17] </b>Tỉnh/Thành phố:
                                    </td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[18]</b> Điện thoại:   
                                   
										<b>[19]</b> Fax:   
                                 
										<b>[20]</b> E-mail: 
                                    </td>
								</tr>
								<tr>
									<td>
										<b>[21] </b> Hợp đồng uỷ quyền hoặc Hợp đồng đại lý thuế, số: 
                                    </td>
									<td colspan="2"> <b>[22] </b>ngày
                                    </td>
								</tr>
							</xsl:if>
						</table>
					</td>
				</tr>
			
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
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số  80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
 <xsl:call-template name="tkhaiHeader-02PTHU-DK">
		<xsl:with-param name="mauTKhai" select="'03/PTHU-DK'"/>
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
						<td class="align-c">1</td>
						<td>Giá cơ sở của kỳ tính thuế</td>
						<td class="align-c"><b>[23]</b></td>
					    <td class="align-c">USD/thùng</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct23)"/></td>
					</tr>
					<tr>
						<td class="align-c">2</td>
						<td>Sản lượng dầu lãi được chia theo quý trong kỳ tính thuế</td>
						<td class="align-c"/>
						<td class="align-c"/>
					    <td class="align-c"/>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>a) Quý I:</td>
						<td class="align-c"><b>[24]</b></td>
						<td class="align-c">Thùng</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct24)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>b) Quý II:</td>
						<td class="align-c"><b>[25]</b></td>
						<td class="align-c">Thùng</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct25)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>c) Quý III:</td>
						<td class="align-c"><b>[26]</b></td>
						<td class="align-c">Thùng</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct26)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>d) Quý IV:</td>
						<td class="align-c"><b>[27]</b></td>
						<td class="align-c">Thùng</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct27)"/></td>
					</tr>
					<tr>
						<td class="align-c">3</td>
						<td>Giá bán dầu thô trung bình quý trong kỳ tính thuế</td>
						<td class="align-c"/>
						<td class="align-c"/>
						<td class="align-c"/>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>a) Quý I:</td>
						<td class="align-c"><b>[28]</b></td>
						<td class="align-c">USD/thùng</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct28)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>b) Quý II:</td>
						<td class="align-c"><b>[29]</b></td>
						<td class="align-c">USD/thùng</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct29)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>c) Quý III:</td>
						<td class="align-c"><b>[30]</b></td>
						<td class="align-c">USD/thùng</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct30)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>d) Quý IV:</td>
						<td class="align-c"><b>[31]</b></td>
						<td class="align-c">USD/thùng</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct31)"/></td>
					</tr>
					<tr>
						<td class="align-c">4</td>
						<td>Số phụ thu phải nộp trong kỳ tính thuế:<br/>
						[32] = [33]+[38]+[43]+[48]</td>
						<td class="align-c"><b>[32]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct32)"/></td>
					</tr>
					<tr>
						<td class="align-c">4.1</td>
						<td>Quý I: [33] = [34] hoặc [37]</td>
						<td class="align-c"><b>[33]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct33)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>a) Trường hợp ❴1,2*[23]❵ &lt; [28] ≤ ❴1,5*[23]❵:</td>
						<td class="align-c"><b>[34]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct34)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>[34] = 50%*❴[28]–1,2*[23]}*[24]</td>
						<td class="align-c"/>
						<td class="align-c"/>
						<td class="align-r"/>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>b) Trường hợp [28] &gt; ❴1,5*[23]}:</td>
						<td class="align-c"><b/></td>
						<td class="align-c"/>
						<td class="align-r"/>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>- Phụ thu theo mức 50% <br/> [35] = 50%*❴1,5*[23]–1,2*[23]}*[24]</td>
						<td class="align-c"><b>[35]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct35)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>- Phụ thu theo mức 60% <br/>[36] = 60%*❴[28]–1,5*[23]}*[24]</td>
						<td class="align-c"><b>[36]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct36)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>- Cả quý: [37] = [35]+[36] </td>
						<td class="align-c"><b>[37]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct37)"/></td>
					</tr>
					<tr>
						<td class="align-c">4.2</td>
						<td>Quý II: [38] = [39] hoặc [42]</td>
						<td class="align-c"><b>[38]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct38)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>a) Trường hợp ❴1,2*[23]❵ &lt; [29] ≤ ❴1,5*[23]❵:</td>
						<td class="align-c"><b>[39]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct39)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>[39] = 50%*❴[29]–1,2*[23]}*[25]</td>
						<td class="align-c"/>
						<td class="align-c"/>
						<td class="align-r"/>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>b) Trường hợp [29] &gt; ❴1,5*[23]}:</td>
						<td class="align-c"/>
						<td class="align-c"/>
						<td class="align-r"/>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>- Phụ thu theo mức 50% <br/> [40] = 50%*❴1,5*[23]–1,2*[23]}*[25]</td>
						<td class="align-c"><b>[40]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct40)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>- Phụ thu theo mức 60% <br/>[41] = 60%*❴[29]–1,5*[23]}*[25]</td>
						<td class="align-c"><b>[41]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct41)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>- Cả quý:[42] = [40]+[41]</td>
						<td class="align-c"><b>[42]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct42)"/></td>
					</tr>
					<tr>
						<td class="align-c">4.3</td>
						<td>Quý III: [43] = [44] hoặc [47]</td>
						<td class="align-c"><b>[43]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct43)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>a) Trường hợp ❴1,2*[23]❵ &lt; [30] ≤ ❴1,5*[23]❵:</td>
						<td class="align-c"><b>[44]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct44)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>b) Trường hợp [30] &gt; ❴1,5*[23]❵:</td>
						<td class="align-c"/>
						<td class="align-c"/>
						<td class="align-r"/>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>- Phụ thu theo mức 50% <br/>[45] = 50%*❴1,5*[23]–1,2*[23]❵*[26]</td>
						<td class="align-c"><b>[45]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct45)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>- Phụ thu theo mức 60% <br/>[46] = 60%*❴[30]–1,5*[23]❵*[26]</td>
						<td class="align-c"><b>[46]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct46)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>- Cả quý: [47] = [45]+[46]</td>
						<td class="align-c"><b>[47]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct47)"/></td>
					</tr>
					<tr>
						<td class="align-c">4.4</td>
						<td>Quý IV: [48] = [49] hoặc [52]</td>
						<td class="align-c"><b>[48]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct48)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>a) Trường hợp ❴1,2*[23]❵ &lt; [31] ≤ ❴1,5*[23]❵:</td>
						<td class="align-c"><b>[49]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct49)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>[49] = 50%*❴[31]–1,2*[23]❵*[27]</td>
						<td class="align-c"/>
						<td class="align-c"/>
						<td class="align-r"/>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>b) Trường hợp [31] &gt; ❴1,5*[23]❵:</td>
						<td class="align-c"/>
						<td class="align-c"/>
						<td class="align-r"/>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>- Phụ thu theo mức 50% <br/>[50] = 50%*❴1,5*[23]–1,2*[23]❵*[27]</td>
						<td class="align-c"><b>[50]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct50)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>- Phụ thu theo mức 60%<br/>[51] = 60%*❴[31]–1,5*[23]❵*[27]</td>
						<td class="align-c"><b>[51]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct51)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>- Cả quý: [52] = [50]+[51]</td>
						<td class="align-c"><b>[52]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct52)"/></td>
					</tr>
					<tr>
						<td class="align-c">5</td>
						<td>Số phụ thu tạm tính đã kê khai trong kỳ tính thuế:<br/>[53]=[54]+[55]+[56]+[57]</td>
						<td class="align-c"><b>[53]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct53)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>a) Quý I</td>
						<td class="align-c"><b>[54]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct54)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>b) Quý II</td>
						<td class="align-c"><b>[55]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct55)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>c) Quý III</td>
						<td class="align-c"><b>[56]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct56)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>d) Quý IV</td>
						<td class="align-c"><b>[57]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct57)"/></td>
					</tr>
					<tr>
						<td class="align-c">6</td>
						<td>Số phụ thu nộp thừa của kỳ tính thuế trước (nếu có)</td>
						<td class="align-c"><b>[58]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct58)"/></td>
					</tr>
					<tr>
						<td class="align-c"/>
						<td>Chênh lệch giữa số tiền thuế phải nộp theo quyết toán với số đã kê khai trong kỳ tính thuế [58a]=[32]-[53]</td>
						<td class="align-c"><b>[58a]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct58a)"/></td>
					</tr>
					<tr>
						<td class="align-c">7</td>
						<td>Số phụ thu nộp thiếu (hoặc thừa) trong kỳ tính thuế: [59] = [32]-[53]-[58]</td>
						<td class="align-c"><b>[59]</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonVi"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct59)"/></td>
					</tr>
					<tr>
						<td class="align-c">8</td>
						<td>Tỷ giá quy đổi</td>
						<td class="align-c"><b>[60]</b></td>
						<td class="align-c">USD/VND</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct60)"/></td>
					</tr>
					</table>
					<xsl:call-template name="tkhaiFooter"/>
					<br/>
				<div>         <b><u><i>Ghi chú:</i></u> </b></div> 
				<div><i>         - Trường hợp một NNT khai thác đồng thời dầu thô, condensate thì kê khai thành từng tờ khai riêng biệt.</i></div>
				<div><i>         - Trường hợp dầu thô, condensate bán tại thị trường Việt Nam hoặc Chính phủ có quy định khác thì đồng tiền nộp thuế là đồng Việt Nam; tỷ giá quy đổi thực hiện theo quy định pháp luật về kế toán.</i></div>
				<div><i>         - USD: đô la Mỹ; VND: đồng Việt Nam.</i></div>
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