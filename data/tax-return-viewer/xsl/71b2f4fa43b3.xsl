<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="BieuNguDatNuoc">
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
	</xsl:template><xsl:template name="tkhaiHeader-01-LNCL-VSP">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				<tr>
						<td class="align-c"><b>[01]</b> Dầu thô: [ <xsl:if test="$tkchinh/Header/LoaiDauKhi/ct01 = 'true' or $tkchinh/Header/LoaiDauKhi/ct01 = '1' "> X </xsl:if>]     
                       <b> [02]</b> Condensate: [<xsl:if test="$tkchinh/Header/LoaiDauKhi/ct02 = 'true' or $tkchinh/Header/LoaiDauKhi/ct02 = '1' "> X </xsl:if>]    
                       <b> [03]</b> Khí thiên nhiên: [<xsl:if test="$tkchinh/Header/LoaiDauKhi/ct03 = 'true' or $tkchinh/Header/LoaiDauKhi/ct03 = '1' "> X </xsl:if>]  </td> 
                       </tr>
                       <tr>
                   <td class="align-c"><b> [04]</b> Kết dư dầu: [<xsl:if test="$tkchinh/Header/LoaiDauKhi/ct04 = 'true' or $tkchinh/Header/LoaiDauKhi/ct04 = '1' "> X </xsl:if>]     
                       <b> [05]</b> Kết dư condensate: [<xsl:if test="$tkchinh/Header/LoaiDauKhi/ct05 = 'true' or $tkchinh/Header/LoaiDauKhi/ct05 = '1' "> X </xsl:if>]    
                       <b> [06]</b> Kết dư khí: [<xsl:if test="$tkchinh/Header/LoaiDauKhi/ct06 = 'true' or $tkchinh/Header/LoaiDauKhi/ct06= '1' "> X </xsl:if>]      </td> 
				</tr>
				<tr>
					<td class="align-c">
						<b>[07]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[08]</b> Lần đầu: [X] <b>[09] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[08]</b> Lần đầu: [ ] <b>[09] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			</table>
			<br/>
			<table class="ttinnnt_table">
				<tr>
					<td colspan="3">
						<b>[10] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[11] Mã số thuế: </b>
						<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[12]</b> Hợp đồng dầu khí (PSC) lô: <xsl:value-of select="$tkchinh/Header/ct12"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[13]</b> Mã số thuế hợp đồng dầu khí: <xsl:value-of select="$tkchinh/Header/ct13"/>
					</td>
					</tr>
				<tr>
					<td>
						<b>[14] </b> Địa chỉ nhà điều hành PSC: <xsl:value-of select="$tkchinh/Header/ct14"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[15]</b> Xã/Phường/Đặc khu: <xsl:value-of select="$tkchinh/Header/ct15_ten_xa"/>
					</td>
					<td colspan="2">
						<b>[16]</b> Tỉnh/Thành phố: <xsl:value-of select="$tkchinh/Header/ct16"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[17] </b> Điện thoại: <xsl:value-of select="$tkchinh/Header/ct17"/>
					</td>
					<td>
						<b>[18] </b>Fax: <xsl:value-of select="$tkchinh/Header/ct18"/>
					</td>
					<td>
						<b>[19]</b> E-mail: <xsl:value-of select="$tkchinh/Header/ct19"/>
					</td>
				</tr>
							<xsl:if test="$ttkthue/DLyThue">
								<tr>
									<td colspan="3">
										
										<b>[20] Tên đơn vị được uỷ quyền [<xsl:if test="$tkchinh/Header/CT17/donViUyQuyen = 'true' "> X </xsl:if>] hoặc Đại lý thuế [<xsl:if test="$tkchinh/Header/CT17/daiLyThue = 'true' "> X </xsl:if>]:
                                            <xsl:if test="$tkchinh/Header/CT17/donViUyQuyen = 'true' ">
												<xsl:value-of select="$tkchinh/Header/tenDonViUyQuyen"/> 
											</xsl:if>
											<xsl:if test="$tkchinh/Header/CT17/daiLyThue = 'true' ">
												<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
											</xsl:if>
										</b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[21] Mã số thuế: </b>
										<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
									</td>
								</tr>
								<tr colspan="3">
									<td>
										<b>[22]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
									</td>
								</tr>
								<tr>
									<td>
										<b>[23]</b> Xã/Phường/Đặc khu: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
									</td>
									<td colspan="2">
										<b>[24] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
									</td>
								</tr>
								<tr>
									<td>
										<b>[25]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
									</td>
									<td>
										<b>[26]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
									</td>
									<td>
										<b>[27]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
									</td>
								</tr>
								<tr>
									<td>
										<b>[28] </b> Hợp đồng uỷ quyền hoặc Hợp đồng đại lý thuế, số: <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
									</td>
									<td colspan="2"> ngày <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'yyyy')"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3">
										
										<b>[20] Tên đơn vị được uỷ quyền [<xsl:if test="$tkchinh/Header/CT17/donViUyQuyen = 'true' "> X </xsl:if>] hoặc Đại lý thuế [<xsl:if test="$tkchinh/Header/CT17/daiLyThue = 'true' "> X </xsl:if>]:
                                            <xsl:if test="$tkchinh/Header/CT17/donViUyQuyen = 'true' ">
												<xsl:value-of select="$tkchinh/tenDonViUyQuyen"/>
											</xsl:if>
											<xsl:if test="$tkchinh/Header/CT17/daiLyThue = 'true' "> </xsl:if>
										</b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[21] Mã số thuế: </b>
									</td>
								</tr>
								<tr colspan="3">
									<td>
										<b>[22]</b> Địa chỉ: 
                                    </td>
								</tr>
								<tr>
									<td>
										<b>[23]</b> Xã/Phường/Đặc khu: 
                                    </td>
									<td colspan="2">
										<b>[24] </b>Tỉnh/Thành phố:
                                    </td>
								</tr>
								<tr>
									<td>
										<b>[25]</b> Điện thoại: 
                                    </td>
									<td>
										<b>[26]</b> Fax: 
                                    </td>
									<td>
										<b>[27]</b> E-mail: 
                                    </td>
								</tr>
								<tr>
									<td>
										<b>[28] </b> Hợp đồng uỷ quyền hoặc Hợp đồng đại lý thuế, số: 
                                    </td>
									<td colspan="2"> ngày  tháng  năm 
                                    </td>
								</tr>
							</xsl:if>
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
 <xsl:template name="tkhaiFooter_TT80">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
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
				
				<td width="20%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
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
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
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
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo nghị định 373/2025/NĐ-CP'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader-01-LNCL-VSP">
		<xsl:with-param name="mauTKhai" select="'01/LNCN-DK'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<!-- <xsl:with-param name="ghuchuTK"   select="'(Liên doanh Việt - Nga “Vietsovpetro”)'"/> -->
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
							<td class="align-c"><b>I</b></td>
							<td class="align-l"><b>Tiền lãi dầu khí đối với dầu khí xuất bán</b></td>
							<td/>
							<td/>
							<td/>
						  </tr> 
						  <tr>
							<td class="align-c">1</td>
							<td class="align-l">Sản lượng dầu, khí xuất bán</td>
							<td class="align-c">[29]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/CT29/ten_donvitinh)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT29/giaTri)"/></td>
						  </tr> 
						  <tr>
							<td class="align-c">2</td>
							<td class="align-l">Sản lượng dầu thô, khí thiên nhiên xuất bán quy đổi </td>
							<td class="align-c">[30]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/CT30/ten_donvitinh)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT30/giaTri)"/></td>
						  </tr>
					     <tr>
							<td class="align-c">3</td>
							<td class="align-l">Hệ số quy đổi </td>
							<td class="align-c">[31]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/CT31/ten_donvitinh)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT31/giaTri)"/></td>
   						  </tr>						  
					     <tr>
							<td class="align-c">4</td>					     
            				<td class="align-l">Giá bán</td>
							<td class="align-c">[32]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/CT32/ten_donvitinh)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT32/giaTri)"/></td>
						  </tr>						  
					     <tr>
							<td class="align-c">5</td>					     
            				<td class="align-l">Doanh thu thực hiện</td>
							<td class="align-c">[33]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>													
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct33)"/></td>
						  </tr>						  
					    <tr>
							<td class="align-c">6</td>					     					    
							<td class="align-l">Thuế tài nguyên tạm tính phải nộp</td>
							<td class="align-c">[34]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>																			
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct34)"/></td>
						  </tr>						  
						  <tr>
							<td class="align-c">7</td>					     					    
							<td class="align-l">Thuế xuất khẩu</td>
							<td class="align-c">[35]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>																												
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct35)"/></td>
						  </tr>      
						  <tr>
						    <td class="align-c">8</td>					     					    
							<td class="align-l">Thuế đặc biệt tạm tính phải nộp</td>
							<td class="align-c">[36]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>																																	
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct36)"/></td>
						  </tr>     
						   <tr>
							<td class="align-c">9</td>
							<td class="align-l"> Số phụ thu tạm tính phải nộp</td>
							<td class="align-c">[37]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>		
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct37)"/></td>																															
						  </tr>
						  <tr>
						    <td class="align-c">10</td>					     					    
							<td class="align-l">Các loại thuế khác (nếu có)</td>
							<td class="align-c">[38]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>																						
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct38)"/></td>
						  </tr>     
						   <tr>
							<td class="align-c">11</td>
							<td class="align-l">Dầu, khí thu hồi chi phí</td>
							<td class="align-c">[39]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>														
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct39)"/></td>
						  </tr>
						  <tr>
							<td class="align-c">12</td>
							<td class="align-l">Chi phí để lại theo kế hoạch</td>
							<td class="align-c">[40]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>														
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct40)"/></td>
						  </tr>
						  <tr>
							<td class="align-c">13</td>
							<td class="align-l">Chi phí được trừ khác</td>
							<td class="align-c">[41]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>														
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct41)"/></td>
						  </tr>
						  <tr>
							<td class="align-c">14</td>
							<td class="align-l">Lợi nhuận trước thuế [42 VSP]=[33]-[34]-[35]-[36]-[37]-[38]-[40]-[41] hoặc [42 PSC]=[33]-[34]-[35]-[38]-[39]-[41] </td>
							<td class="align-c">[42]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>														
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct42)"/></td>
						  </tr>
						  <tr>
							<td class="align-c">15</td>
							<td class="align-l"> Thuế suất thuế TNDN tạm nộp</td>
							<td class="align-c">[43]</td>
							<td class="align-c">%</td>													
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct43)"/></td>
						  </tr>
						  <tr>
							<td class="align-c">16</td>
							<td class="align-l">Thuế TNDN tạm nộp [44] = [42 ] x [43]</td>
							<td class="align-c">[44]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>														
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct44)"/></td>
						  </tr>
						   <tr>
							<td class="align-c">17</td>
							<td class="align-l">Lãi dầu, khí sau thuế/Lợi nhuận sau thuế [45] = [42] - [44]</td>
							<td class="align-c">[45]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>														
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct45)"/></td>
						  </tr>
						  <tr>
							<td class="align-c">18</td>
							<td class="align-l">Tỷ lệ chia cho nước chủ nhà</td>
							<td class="align-c">[46]</td>
						    <td class="align-c">%</td>												
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct46)"/></td>
						  </tr>
						  <tr>
							<td class="align-c">19</td>
							<td class="align-l">Tiền lãi dầu khí sau thuế của nước chủ nhà  [47] = [45] x [46]</td>
							<td class="align-c">[47]</td>
						    <td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>												
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct47)"/></td>
						  </tr>
						  <tr>
							<td class="align-c">20</td>
							<td class="align-l">Thu nhập khác/các khoản chia khác của nước chủ nhà</td>
							<td class="align-c">[48]</td>
						    <td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>												
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct48)"/></td>
						  </tr>
						  <tr>
							<td class="align-c">21</td>
							<td class="align-l">1,5% phí quản lý, giám sát các Hợp đồng dầu khí [49] = [47] x 1,5%</td>
							<td class="align-c">[49]</td>
						    <td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>												
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct49)"/></td>
						  </tr>
						  <tr>
							<td class="align-c">22</td>
							<td class="align-l">Lãi dầu, khí nước chủ nhà còn lại của Hợp đồng dầu khí [50]=[47] +[48]-[49]</td>
							<td class="align-c">[50]</td>
						    <td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>												
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct50)"/></td>
						  </tr>
						  <tr>
							<td class="align-c"><i>22.1</i></td>
							<td class="align-l"><i>Tỷ lệ (%) nộp ngân sách</i></td>
							<td class="align-c"><i>[51]</i></td>
						      <td class="align-c"><i>%</i></td>											
							<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct51)"/></i></td>
						  </tr>
						  <tr>
							<td class="align-c"><i>22.2</i></td>
							<td class="align-l"><i>Tỷ lệ (%) để lại Công ty mẹ - PVN</i></td>
							<td class="align-c"><i>[52]</i></td>
						      <td class="align-c"><i>%</i></td>											
							<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct52)"/></i></td>
						  </tr>
						  <tr>
							<td class="align-c"><i>22.3</i></td>
							<td class="align-l"><i>Số tiền nộp trực tiếp vào ngân sách [53 VSP] = ([51] x [47])+[48] hoặc [53 PSC] = [51]x([47]- [49])+ [48]</i></td>
							<td class="align-c"><i>[53]</i></td>
						    <td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>											
							<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct53)"/></i></td>
						  </tr>
						  <tr>
							<td class="align-c"><i>22.4</i></td>
							<td class="align-l"><i>Số tiền nộp về Công ty mẹ - PVN[54 VSP] = [52] x [47] hoặc [54 PSC] = [52] x ([47]- [49])</i></td>
							<td class="align-c"><i>[54]</i></td>
						    <td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>											
							<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct54)"/></i></td>
						  </tr>
						  <tr>
							<td class="align-c">23</td>
							<td class="align-l">Tỷ giá quy đổi</td>
							<td class="align-c">[55]</td>
						    <td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>												
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct55)"/></td>
						  </tr>
						  <tr>
							<td class="align-c"><b>II</b></td>
							<td class="align-l"><b>Tiền lãi dầu khí đối với tiền kết dư (áp dụng cho Liên doanh Vietsoveptro)</b></td>
							<td/>
							<td/>
							<td/>
						  </tr>
						  <tr>
							<td class="align-c">1</td>
							<td class="align-l">Số tiền kết dư của phần dầu khí để lại</td>
							<td class="align-c">[56]</td>
						    <td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>												
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct56)"/></td>
						  </tr>
						  <tr>
							<td class="align-c"><i>1.1</i></td>
							<td class="align-l"><i>Tiền kết dư phần dầu khí để lại theo giá kế hoạch không sử dụng hết</i></td>
							<td class="align-c"><i>[57]</i></td>
						    <td class="align-c"><i><xsl:value-of select="($tkchinh/ten_DonVi)"/></i></td>												
							<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct57)"/></i></td>
						  </tr>
						  <tr>
							<td class="align-c"><i>1.2</i></td>
							<td class="align-l"><i>Tiền kết dư phần chênh lệch giá dầu khí thực tế cao hơn giá kế hoạch </i></td>
							<td class="align-c"><i>[58]</i></td>
						    <td class="align-c"><i><xsl:value-of select="($tkchinh/ten_DonVi)"/></i></td>										
							<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct58)"/></i></td>
						  </tr>
						  <tr>
							<td class="align-c">2</td>
							<td class="align-l">Số phụ thu tạm tính phải nộp</td>
							<td class="align-c">[59]</td>
						    <td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>												
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct59)"/></td>
						  </tr>
						  <tr>
							<td class="align-c">3</td>
							<td class="align-l">Thuế TNDN tạm nộp</td>
							<td class="align-c">[60]</td>
						    <td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>												
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct60)"/></td>
						  </tr>
						   <tr>
							<td class="align-c">4</td>
							<td class="align-l">Lợi nhuận sau thuế [61]=[56]-[59]-[60]</td>
							<td class="align-c">[61]</td>
						    <td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>												
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct61)"/></td>
						  </tr>
						  <tr>
							<td class="align-c">5</td>
							<td class="align-l">Tỷ lệ chia cho nước chủ nhà</td>
							<td class="align-c">[62]</td>
						    <td class="align-c">%</td>											
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct62)"/></td>
						  </tr>
						  <tr>
							<td class="align-c">6</td>
							<td class="align-l">Tiền lãi dầu, khí được chia của nước chủ nhà  [63]=[61]x[62]</td>
							<td class="align-c">[63]</td>
						    <td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>												
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct63)"/></td>
						  </tr>
						  <tr>
							<td class="align-c"><i>6.1</i></td>
							<td class="align-l"><i>Tỷ lệ (%) nộp ngân sách</i></td>
							<td class="align-c"><i>[64]</i></td>
						    <td class="align-c"><i>%</i></td>											
							<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct64)"/></i></td>
						  </tr>
						  <tr>
							<td class="align-c"><i>6.2</i></td>
							<td class="align-l"><i>Tỷ lệ (%) để lại Công ty mẹ - PVN </i></td>
							<td class="align-c"><i>[65]</i></td>
						     <td class="align-c"><i>%</i></td>										
							<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct65)"/></i></td>
						  </tr>
						  <tr>
							<td class="align-c"><i>6.3</i></td>
							<td class="align-l"><i>Số tiền nộp trực tiếp vào ngân sách [66] = [63] x [64]</i></td>
							<td class="align-c"><i>[66]</i></td>
						    <td class="align-c"><i><xsl:value-of select="($tkchinh/ten_DonVi)"/></i></td>											
							<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct66)"/></i></td>
						  </tr>
						  <tr>
							<td class="align-c"><i>6.4</i></td>
							<td class="align-l"><i>Số tiền nộp về Công ty mẹ - PVN [67] = [63] x [65]</i></td>
							<td class="align-c"><i>[67]</i></td>
						    <td class="align-c"><i><xsl:value-of select="($tkchinh/ten_DonVi)"/></i></td>											
							<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct67)"/></i></td>
						  </tr>
						 <tr>
							<td class="align-c">7</td>
							<td class="align-l">Tỷ giá quy đổi</td>
							<td class="align-c">[68]</td>
						    <td class="align-c">VND/USD</td>											
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct68)"/></td>
						  </tr>
 			 </table>																																
				
		 </div>		
      </div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter_TT80"/>
	<div>         <b><u><i>Ghi chú:</i></u> </b></div> 
				<div><i>         - Chỉ tiêu [10]: Tên người nộp thuế là Tập đoàn Công nghiệp - Năng lượng Quốc gia Việt Nam (Lô…), Liên doanh Việt -Nga “Vietsovpetro” </i></div>
				<div><i>         Trường hợp NNT khai thác đồng thời dầu thô, condensate, khí thiên nhiên thì kê khai thành từng tờ khai riêng biệt.</i></div>
				<div><i>         - USD: đô la Mỹ; VND: đồng Việt Nam, VSP: Liên doanh Việt - Nga “Vietsovpetro”; PSC: Hợp đồng dầu khí.</i></div>
<div id="sigDiv"/>
</td>
</tr>
</table>	   
	</xsl:template>		
</xsl:stylesheet>